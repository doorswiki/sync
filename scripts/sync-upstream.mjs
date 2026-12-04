import fs from 'node:fs';
import path from 'node:path';

const WIKIWIRE_UA = 'WikiWire/1.0 (https://github.com/doorswiki/sync; github-actions; doorswiki)';

// Overridable for local testing against a fake MediaWiki instance.
const UPSTREAM_API = process.env.UPSTREAM_API || 'https://doorsgame.wiki/w/api.php';
const REPO_ROOT = process.env.SYNC_UPSTREAM_ROOT || process.cwd();

// Dry run prints what would change without touching anything.
const DRY_RUN = process.env.SYNC_UPSTREAM_DRY_RUN === '1';

const PAGES_FILE = path.join(REPO_ROOT, 'scripts', 'pages.json');

// Namespaces imported in full (every page), in addition to `pages.json`
// entries. Each entry maps a namespace to the repo root that WikiWire reads
// it back from and the file extension for its content model:
//   - `Html`   is the HTML content-model namespace used for site-JS pages.
//   - `Bucket` is the JSON content-model namespace used for structured data.
// Both live on the Official DOORS Wiki (doorsgame.wiki).
const AUTO_IMPORT_NAMESPACES = [
  { namespace: 'Html', root: 'html/shared-lang', extension: 'html' },
  { namespace: 'Bucket', root: 'bucket/shared-lang', extension: 'json' },
];

function sleep(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

class MediaWikiClient {
  constructor(apiUrl, username = '', password = '') {
    this.apiUrl = apiUrl;
    this.username = username;
    this.password = password;
    this.cookies = new Map();
  }

  mergeCookies(headers) {
    const list = typeof headers.getSetCookie === 'function'
      ? headers.getSetCookie()
      : (headers.get('set-cookie') ? [headers.get('set-cookie')] : []);

    for (const item of list) {
      for (const line of item.split(/,(?=[^;]+?=)/)) {
        const nv = line.split(';')[0].trim();
        const eq = nv.indexOf('=');
        if (eq !== -1) {
          this.cookies.set(nv.slice(0, eq).trim(), nv.slice(eq + 1).trim());
        }
      }
    }
  }

  getCookieHeader() {
    if (this.cookies.size === 0) return {};
    return {
      Cookie: [...this.cookies.entries()].map(([k, v]) => `${k}=${v}`).join('; '),
    };
  }

  async post(params) {
    const body = new URLSearchParams({
      format: 'json',
      formatversion: '2',
      ...params,
    });

    // Network hiccups (and Cloudflare challenges) are common from CI runners.
    // Retry with backoff, then surface the real error instead of silently
    // pretending the wiki had no content.
    let lastError;

    for (let attempt = 1; attempt <= 4; attempt++) {
      try {
        const res = await fetch(this.apiUrl, {
          method: 'POST',
          headers: {
            'User-Agent': WIKIWIRE_UA,
            'Content-Type': 'application/x-www-form-urlencoded',
            'Accept': 'application/json',
            ...this.getCookieHeader(),
          },
          body,
        });

        this.mergeCookies(res.headers);

        if (!res.ok) {
          const detail = await res.text();
          const cfRay = res.headers.get('cf-ray');
          const isCfChallenge = detail.includes('Checking your connection') || detail.includes('Just a moment') || detail.includes('cf-mitigated') || detail.includes('unusual activity');
          if (isCfChallenge) {
            throw new Error(
              `Cloudflare Bot Challenge (HTTP ${res.status}${cfRay ? `; cf-ray=${cfRay}` : ''})`
            );
          }
          throw new Error(
            `HTTP ${res.status} ${res.statusText}${cfRay ? `; cf-ray=${cfRay}` : ''}: ${detail.slice(0, 150)}`
          );
        }

        const data = await res.json();

        if (data && data.error) {
          throw new Error(`MediaWiki API error: ${data.error.code}: ${data.error.info ?? 'unknown error'}`);
        }

        return data;
      } catch (err) {
        lastError = err;
        if (attempt < 4) {
          const wait = attempt * 2000;
          console.warn(`[WARN] ${this.apiUrl} request failed (attempt ${attempt}/4): ${err.message}; retrying in ${wait / 1000}s`);
          await sleep(wait);
        }
      }
    }

    throw lastError;
  }

  async login() {
    if (!this.username || !this.password) return;
    try {
      const tokenRes = await this.post({
        action: 'query',
        meta: 'tokens',
        type: 'login',
      });
      const loginToken = tokenRes.query?.tokens?.logintoken;
      if (!loginToken) {
        console.warn(`[WARN] Login to ${this.apiUrl} did not return a login token; continuing anonymously`);
        this.cookies.clear();
        return;
      }

      let loginRes = await this.post({
        action: 'login',
        lgname: this.username,
        lgpassword: this.password,
        lgtoken: loginToken,
      });

      // Some MediaWiki installs answer the first login attempt with NeedToken
      // even after fetching a token (usually a cookie/session quirk). Retry
      // with the token they hand back, like the main action does.
      let attempts = 0;
      while (loginRes.login?.result === 'NeedToken' && loginRes.login.token && attempts < 3) {
        loginRes = await this.post({
          action: 'login',
          lgname: this.username,
          lgpassword: this.password,
          lgtoken: loginRes.login.token,
        });
        attempts += 1;
      }

      if (loginRes.login?.result === 'Success') {
        console.log(`[AUTH] Logged in to ${this.apiUrl} as ${this.username}`);
      } else {
        console.warn(`[WARN] Login to ${this.apiUrl} returned: ${loginRes.login?.reason ?? loginRes.login?.result}; continuing anonymously`);
        // Do not keep a half-authenticated session around: a broken session
        // cookie can make otherwise-public read requests fail.
        this.cookies.clear();
      }
    } catch (err) {
      console.warn(`[WARN] Login attempt to ${this.apiUrl} failed: ${err.message}; continuing anonymously`);
      this.cookies.clear();
    }
  }

  // Batched query; up to 50 titles per request. Resolves redirects when the
  // caller asks for them. Returns Map<title, {status, content?, to?}>.
  async fetchPages(titles, { redirects = false } = {}) {
    const out = new Map();

    for (let i = 0; i < titles.length; i += 50) {
      const chunk = titles.slice(i, i + 50);
        const params = {
          action: 'query',
          prop: 'revisions',
          rvprop: 'content',
          rvslots: 'main',
          titles: chunk.join('|'),
        };
        if (redirects) params.redirects = '1';
        const data = await this.post(params);

      // A missing `query.pages` means the response was not a normal page query
      // (for example, a blocked request). Never interpret that as "every page
      // was deleted".
      if (!data.query || !Array.isArray(data.query.pages)) {
        throw new Error(`MediaWiki API returned no page data for a batch starting with "${chunk[0]}"`);
      }

      const resolved = new Map((data.query?.redirects ?? []).map((r) => [r.from, r.to]));
      const normalized = new Map((data.query?.normalized ?? []).map((n) => [n.from, n.to]));
      const byTitle = new Map((data.query?.pages ?? []).map((p) => [p.title, p]));
      const lookup = (title) => normalized.get(title) ?? title;

      for (const title of chunk) {
        const to = redirects ? (resolved.get(title) ?? resolved.get(lookup(title))) : undefined;

        if (to !== undefined) {
          const page = byTitle.get(lookup(to));
          if (!page || page.missing) {
            out.set(title, { status: 'missing' });
            continue;
          }
          const content = page.revisions?.[0]?.slots?.main?.content ?? page.revisions?.[0]?.content ?? '';
          out.set(title, { status: 'redirect', to, content });
          continue;
        }

        const page = byTitle.get(lookup(title));
        if (!page || page.missing) {
          out.set(title, { status: 'missing' });
          continue;
        }
        const content = page.revisions?.[0]?.slots?.main?.content ?? page.revisions?.[0]?.content ?? '';
        out.set(title, { status: 'ok', content });
      }
    }

    return out;
  }

  // Numeric id of a namespace by name/canonical name (case-insensitive) or id
  // string. Returns null when the wiki has no such namespace.
  async namespaceId(namespace) {
    const data = await this.post({ action: 'query', meta: 'siteinfo', siprop: 'namespaces' });
    const namespaces = data.query?.namespaces ?? {};
    const wanted = String(namespace).toLowerCase();

    for (const ns of Object.values(namespaces)) {
      if (String(ns.id) === String(namespace)) { return ns.id; }
      if (String(ns.name ?? '').toLowerCase() === wanted) { return ns.id; }
      if (String(ns.canonical ?? '').toLowerCase() === wanted) { return ns.id; }
    }

    return null;
  }

  // Every page title in a namespace, following apcontinue paging.
  async listNamespacePages(namespace) {
    const id = await this.namespaceId(namespace);
    if (id === null) {
      console.warn(`[WARN] Upstream wiki has no "${namespace}" namespace; skipping auto-import`);
      return [];
    }

    const out = [];
    let apcontinue;

    do {
      const params = { action: 'query', list: 'allpages', apnamespace: String(id), aplimit: '500' };
      if (apcontinue !== undefined) { params.apcontinue = apcontinue; }
      const data = await this.post(params);
      for (const page of data.query?.allpages ?? []) { out.push(page.title); }
      apcontinue = data.continue?.apcontinue;
    } while (apcontinue !== undefined);

    return out;
  }
}

function rel(relPath) {
  return relPath.split(path.sep).join('/');
}

function normalizeNewlines(text) {
  return text.replace(/\r\n/g, '\n');
}

function loadManifest() {
  if (!fs.existsSync(PAGES_FILE)) {
    throw new Error(`WikiWire upstream: import manifest missing: ${PAGES_FILE}`);
  }
  const raw = JSON.parse(fs.readFileSync(PAGES_FILE, 'utf8'));
  if (raw === null || typeof raw !== 'object' || Array.isArray(raw)) {
    throw new Error(`WikiWire upstream: ${PAGES_FILE} must contain a JSON object of { "Page title": "relative/path" }`);
  }
  return { ...raw };
}

function saveManifest(manifest) {
  if (DRY_RUN) return;
  const sorted = {};
  for (const title of Object.keys(manifest).sort((a, b) => a.localeCompare(b))) {
    sorted[title] = manifest[title];
  }
  fs.writeFileSync(PAGES_FILE, `${JSON.stringify(sorted, null, 2)}\n`, 'utf8');
}

function safeFileName(name) {
  // Strip filesystem-unsafe characters (MediaWiki already disallows most of
  // these in titles) and Windows trailing dots/spaces; never return empty.
  const cleaned = name
    .replace(/[<>:"/\\|?*\x00-\x1F]/g, '_')
    .replace(/[. ]+$/g, '');
  return cleaned.length > 0 ? cleaned : '_';
}

function repoPathForAutoImport(title, namespace, rootPrefix, extension) {
  const prefix = `${namespace}:`;
  const rest = title.toLowerCase().startsWith(prefix.toLowerCase())
    ? title.slice(prefix.length)
    : title;
  return `${rootPrefix}/${safeFileName(rest)}.${extension}`;
}

function writeIfDifferent(filePath, content) {
  const existing = fs.existsSync(filePath) ? fs.readFileSync(filePath, 'utf8') : null;
  if (existing !== null && normalizeNewlines(existing) === normalizeNewlines(content)) {
    return 'unchanged';
  }
  if (DRY_RUN) {
    console.log(`[DRY-RUN] would write ${rel(path.relative(REPO_ROOT, filePath))} (${existing === null ? 'new file' : 'content changed'})`);
    return 'updated';
  }
  fs.mkdirSync(path.dirname(filePath), { recursive: true });
  fs.writeFileSync(filePath, content, 'utf8');
  return 'updated';
}

async function main() {
  const username = process.env.WIKI_USERNAME || '';
  const password = process.env.WIKI_PASSWORD || '';

  const manifest = loadManifest();

  console.log(`Connecting to English upstream wiki (${UPSTREAM_API})...`);
  console.log(`User-Agent: ${WIKIWIRE_UA}`);
  if (DRY_RUN) console.log('Dry run; no files will be written');

  const upstreamClient = new MediaWikiClient(UPSTREAM_API, username, password);
  await upstreamClient.login();

  // Auto-import every page in selected namespaces (e.g. all `Html:` pages),
  // in addition to `pages.json`. Discovered pages are recorded in the
  // manifest so upstream deletions remove the repo copy on a later run.
  for (const { namespace, root, extension } of AUTO_IMPORT_NAMESPACES) {
    const discovered = await upstreamClient.listNamespacePages(namespace);
    let added = 0;
    for (const title of discovered) {
      if (Object.hasOwn(manifest, title)) { continue; }
      manifest[title] = repoPathForAutoImport(title, namespace, root, extension);
      added++;
    }
    console.log(`Auto-importing ${discovered.length} page(s) from ${namespace} namespace (${added} newly discovered)...`);
  }

  const titles = Object.keys(manifest);

  console.log(`Querying ${titles.length} pages from upstream (batched)...`);

  const resolved = await upstreamClient.fetchPages(titles, { redirects: true });

  // For redirect pages, fetch the raw redirect wikitext so the fork keeps a
  // redirect exactly like the upstream wiki instead of the target's content.
  const redirectTitles = titles.filter((title) => resolved.get(title)?.status === 'redirect');
  let rawRedirects = new Map();
  let redirectSourceFetchFailed = false;
  if (redirectTitles.length > 0) {
    try {
      rawRedirects = await upstreamClient.fetchPages(redirectTitles, { redirects: false });
    } catch (err) {
      redirectSourceFetchFailed = true;
      console.warn(`[WARN] Failed to fetch redirect sources: ${err.message}; leaving redirect pages alone this run`);
    }
  }

  let updated = 0;
  let unchanged = 0;
  let mirrored = 0;
  let removed = 0;
  let failed = 0;

  for (const title of titles) {
    const result = resolved.get(title);
    const relPath = manifest[title];
    const absPath = path.join(REPO_ROOT, relPath);

    if (!result) {
      console.warn(`[WARN] No response for ${title}; leaving repo file alone`);
      failed++;
      continue;
    }

    if (result.status === 'missing') {
      if (fs.existsSync(absPath)) {
        if (DRY_RUN) {
          console.log(`[DRY-RUN] would remove ${relPath} (upstream page moved or deleted)`);
        } else {
          fs.rmSync(absPath, { force: true });
        }
      } else {
        console.warn(`[MISSING] ${title} not found upstream and ${relPath} is not in the repo`);
      }
      delete manifest[title];
      removed++;
      console.warn(`[REMOVED] ${title} -> ${relPath} (upstream page moved or deleted; repo copy removed)`);
      continue;
    }

    if (result.status === 'redirect') {
      const raw = rawRedirects.get(title);
      let outcome;
      if (raw && raw.status === 'ok') {
        // Keep the repo copy as the upstream redirect so forks stay in sync.
        outcome = writeIfDifferent(absPath, raw.content);
      } else if (redirectSourceFetchFailed) {
        // The redirect-source request failed (network/Cloudflare), not the page.
        // Leave the repo copy and manifest entry alone rather than deleting.
        console.warn(`[WARN] No raw redirect source for ${title} because the request failed; leaving repo copy alone`);
        failed++;
        continue;
      } else {
        // The redirect page itself was removed (or no raw content). Treat as deleted.
        if (fs.existsSync(absPath)) {
          if (DRY_RUN) {
            console.log(`[DRY-RUN] would remove ${relPath} (redirect target ${result.to} gone but no redirect source)`);
          } else {
            fs.rmSync(absPath, { force: true });
          }
        }
        delete manifest[title];
        removed++;
        console.warn(`[REMOVED] ${title} -> ${relPath} (upstream page moved or deleted; repo copy removed)`);
        continue;
      }
      if (outcome === 'updated') updated++; else unchanged++;
      mirrored++;
      console.log(`[REDIRECT] ${title} -> ${result.to} (repo copy kept and synced as redirect)`);
      continue;
    }

    const outcome = writeIfDifferent(absPath, result.content);
    if (outcome === 'updated') updated++; else unchanged++;
  }

  if (!DRY_RUN) saveManifest(manifest);

  console.log(`Done. ${updated} updated, ${unchanged} up to date, ${mirrored} redirects mirrored, ${removed} removed, ${failed} failed (of ${titles.length}).`);
}

main().catch((err) => {
  console.error(`[ERROR] Upstream sync failed: ${err.stack ?? err.message}`);
  process.exitCode = 1;
});
