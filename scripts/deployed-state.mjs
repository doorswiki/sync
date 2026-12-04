#!/usr/bin/env node
// Per-site deployed-revision state for the WikiWire workflow.
//
// `.wikiwire-deployed` used to hold one commit sha. It now holds a JSON object
// mapping site id -> last successfully deployed commit, so a failure on one
// wiki does not force every other wiki to be re-checked from an old base.
//
// `base` chooses the oldest recorded revision as the merge base: failed sites
// still see every change they missed, while already-deployed sites no-op.
// `record` advances only the sites whose deployment status is acceptable.

import fs from 'node:fs';
import { execFileSync } from 'node:child_process';

const SHA_RE = /^[0-9a-f]{40}$/;

function parseArgs(argv) {
  const args = { _: [] };

  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];

    if (arg.startsWith('--')) {
      args[arg.slice(2)] = argv[i + 1];
      i++;
    } else {
      args._.push(arg);
    }
  }

  return args;
}

function readState(file) {
  if (!fs.existsSync(file)) return { mode: 'missing', state: {} };

  const raw = fs.readFileSync(file, 'utf8').trim();
  if (raw.length === 0) return { mode: 'missing', state: {} };
  if (SHA_RE.test(raw)) return { mode: 'legacy', state: {}, legacy: raw };

  try {
    const parsed = JSON.parse(raw);
    if (parsed && typeof parsed === 'object' && !Array.isArray(parsed)) {
      const state = {};
      for (const [id, sha] of Object.entries(parsed)) {
        if (typeof sha === 'string' && SHA_RE.test(sha)) state[id] = sha;
      }
      return { mode: 'json', state };
    }
  } catch {
    // Fall through to invalid.
  }

  return { mode: 'invalid', state: {} };
}

function siteIds(configFile) {
  const text = fs.readFileSync(configFile, 'utf8');
  const ids = [];

  for (const line of text.split(/\r?\n/)) {
    const match = /^\s*id\s*=\s*"([^"]+)"\s*$/.exec(line);
    if (match) ids.push(match[1]);
  }

  return ids;
}

function isAncestor(a, b) {
  try {
    execFileSync('git', ['merge-base', '--is-ancestor', a, b], { stdio: 'ignore' });
    return true;
  } catch {
    return false;
  }
}

function commitTime(sha) {
  try {
    const value = execFileSync('git', ['log', '-1', '--format=%ct', sha], { encoding: 'utf8' }).trim();
    return Number(value) || 0;
  } catch {
    return null;
  }
}

function writeOutput(file, lines) {
  if (file) fs.appendFileSync(file, lines.map((line) => `${line}\n`).join(''));
}

function base(args) {
  const stateFile = args.state || '.wikiwire-deployed';
  const configFile = args.config || 'wikiwire.toml';
  const override = (args.override || '').trim();
  const eventBase = (args['event-base'] || '').trim();
  const bootstrap = (args.bootstrap || '').trim();
  const { mode, state, legacy } = readState(stateFile);
  const ids = siteIds(configFile);

  if (override) {
    console.log(`Using the explicit base range starting at ${override}.`);
    writeOutput(args.output, [`sha=${override}`]);
    return;
  }

  let deployed = '';
  let forceFull = false;

  if (mode === 'legacy') {
    deployed = legacy;
    console.log(`Using legacy global deployed revision ${deployed}.`);
  } else if (mode === 'json') {
    const missing = ids.filter((id) => !state[id]);

    if (missing.length > 0) {
      forceFull = true;
      console.log(`::warning::No deployed revision recorded for: ${missing.join(', ')}; syncing every page without a merge base.`);
    } else {
      const times = new Map();
      let unknown = false;

      for (const sha of new Set(Object.values(state))) {
        const time = commitTime(sha);

        if (time === null) {
          unknown = true;
          console.log(`::warning::Ignoring unknown deployed revision: ${sha}`);
          continue;
        }

        times.set(sha, time);
      }

      if (unknown || times.size === 0) {
        forceFull = true;
        console.log('::warning::No usable per-site deployed revisions; syncing every page without a merge base.');
      } else {
        deployed = [...times.entries()].sort((a, b) => a[1] - b[1])[0][0];
        console.log(`Using oldest per-site deployed revision ${deployed} as the merge base.`);
      }
    }
  } else if (mode === 'invalid') {
    forceFull = true;
    console.log('::warning::Ignoring invalid deployed-revision state.');
  }

  if (forceFull) {
    writeOutput(args.output, ['sha=']);
    return;
  }

  if (deployed) {
    writeOutput(args.output, [`sha=${deployed}`]);
    return;
  }

  // No state yet: fall back to the event base or the parent of the last commit
  // that changed synced content.
  let fallback = '';
  if (eventBase && bootstrap) {
    fallback = isAncestor(eventBase, bootstrap) ? eventBase : bootstrap;
  } else {
    fallback = eventBase || bootstrap;
  }

  if (fallback) {
    console.log(`::warning::No deployed-revision state found; bootstrapping from ${fallback}.`);
    writeOutput(args.output, [`sha=${fallback}`]);
  } else {
    console.log('::warning::No deployed-revision state or history found; syncing every page without a merge base.');
    writeOutput(args.output, ['sha=']);
  }
}

function record(args) {
  const stateFile = args.state || '.wikiwire-deployed';
  const configFile = args.config || 'wikiwire.toml';
  const head = (args.head || '').trim();
  const ids = siteIds(configFile);
  const { mode, state, legacy } = readState(stateFile);
  const next = mode === 'legacy'
    ? Object.fromEntries(ids.map((id) => [id, legacy]))
    : { ...state };

  let statuses = {};

  try {
    const raw = process.env.SITE_STATUS || '';
    statuses = raw ? JSON.parse(raw) : {};
  } catch {
    console.log('::warning::Could not parse site_status; leaving deployed revisions unchanged.');
    writeOutput(args.output, ['save=false']);
    return;
  }

  // "excluded" and "skipped" are acceptable: those pages are intentionally
  // not deployed, or there was nothing to deploy. Only real failures and ref
  // mismatches keep a site at its previous revision.
  const acceptable = new Set(['success', 'skipped', 'excluded']);
  let changed = false;

  for (const [siteId, status] of Object.entries(statuses)) {
    if (!ids.includes(siteId)) continue;
    if (!status || !acceptable.has(status.status)) continue;
    if (!SHA_RE.test(head)) continue;

    const current = next[siteId];

    if (current && current !== head && isAncestor(head, current)) {
      console.log(`Not advancing ${siteId}: ${head} is older than ${current}.`);
      continue;
    }

    if (next[siteId] !== head) {
      next[siteId] = head;
      changed = true;
    }
  }

  const sorted = {};
  for (const id of [...ids].sort()) {
    if (next[id]) sorted[id] = next[id];
  }

  if (changed) {
    fs.writeFileSync(stateFile, `${JSON.stringify(sorted, null, 2)}\n`, 'utf8');
    console.log(`Recorded per-site deployed revisions at ${head}.`);
    writeOutput(args.output, ['save=true']);
  } else {
    console.log('No per-site deployed revisions changed.');
    writeOutput(args.output, ['save=false']);
  }
}

const args = parseArgs(process.argv.slice(2));
const command = args._[0];

if (command === 'base') {
  base(args);
} else if (command === 'record') {
  record(args);
} else {
  console.error('Usage: deployed-state.mjs base|record [--state file] [--config file] [--output file] ...');
  process.exit(1);
}
