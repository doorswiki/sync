-- Module:Entity spawning
-- Single module for the entity Spawning section.
--   |main    -> the full Floors/Visions tabber (Template:Entity spawning)
--   |floors  -> just the styled floor indicators (Template:Entity floor spawning)
--   |visions -> just the styled vision indicators (Template:Entity vision spawning)
-- All data comes from Module:EntitySpawningData.
local p = {}
local getArgs = require('Module:Arguments').getArgs
local data = mw.loadData('Module:EntitySpawningData')

local FLOOR_ICONS = {
    ['The Hotel'] = 'The Hotel icon.svg',
    ['The Mines'] = 'The Mines icon.svg',
    ['The Archives'] = 'The Archives icon.png',
    ['The Backdoor'] = 'The Backdoor icon.png',
    ['The Outdoors'] = 'The Outdoors icon.png',
    ['The Stairwell'] = 'The Stairwell icon.png',
    ['Floor 3'] = 'Question icon.png',
}

local function trim(s)
    return tostring(s or ''):gsub('^%s+', ''):gsub('%s+$', '')
end

-- Entries in the data lists may be plain names or tables:
--   'The Backdoor'
--   { 'The Backdoor', tooltip = 'Extra note' }
local function entryName(v)
    if type(v) == 'table' then
        return trim(v[1])
    end
    return trim(v)
end

local function entryTooltip(v)
    if type(v) == 'table' then
        return trim(v.tooltip)
    end
    return ''
end

local function findEntry(list, name)
    for _, v in ipairs(list or {}) do
        if entryName(v) == name then
            return v
        end
    end
    return nil
end

local function has(list, name)
    return findEntry(list, name) ~= nil
end

local function currentPage(frame)
    local parent = frame:getParent()
    local args = {}
    if parent then
        for k, v in pairs(parent.args) do args[k] = v end
    end
    for k, v in pairs(frame.args) do args[k] = v end
    return trim(args.page or mw.title.getCurrentTitle().text)
end

local function styles(frame)
    return frame:extensionTag({ name = 'templatestyles',
        args = { src = 'Entity floor spawning/styles.css' } })
end

local function lookupImage(name, kind)
    local curated = kind == 'Floor' and data.locations[name] or data.visions[name]
    if curated and curated.image and curated.image ~= '' then
        return curated.image
    end
    local bucketName = kind == 'Floor' and 'location' or 'vision'
    local rows = mw.bucket(bucketName).select('page_name', 'image')
        .where({ 'page_name', '=', name }).limit(1).run()
    if rows[1] then
        local image = trim(rows[1].image or '')
        if image ~= '' then
            if not image:lower():find('^file:') then
                image = 'File:' .. image
            end
            return image
        end
    end
    return ''
end

local function icon(frame, title, kind, image)
    local args = { ['1'] = title }
    if image and image ~= '' then args.image = image end
    local ok, rendered = pcall(function()
        return frame:expandTemplate({ title = kind .. ' icon', args = args })
    end)
    return ok and rendered or ''
end

local function item(name, state, iconFile, page, note)
    local label = state == 'yes' and 'Yes' or (state == 'no' and 'No' or 'Unknown')
    local iconHtml = ''
    if iconFile and iconFile ~= '' then
        if not iconFile:lower():find('^file:') then
            iconFile = 'File:' .. iconFile
        end
        iconHtml = '<span class="doorswiki-entity-floor-spawning-icon">[[' .. iconFile
            .. '|20px|link=|alt=]]</span>'
    end
    local tooltip
    if state == 'yes' then
        tooltip = page .. ' appears in [[' .. name .. ']]'
    elseif state == 'no' then
        tooltip = page .. ' does not appear in [[' .. name .. ']]'
    else
        tooltip = page .. "'s appearance in [[" .. name .. ']] is unknown'
    end
    local marker = ''
    if note and note ~= '' then
        tooltip = tooltip .. '<br><br>' .. note
        marker = ' <sup>[?]</sup>'
    end
    return '<div class="doorswiki-entity-floor-spawning-wrapper">'
        .. '<div class="doorswiki-entity-floor-spawning--item doorswiki-entity-floor-spawning--'
        .. state .. ' ext-floatingui-reference" data-state="' .. state .. '">'
        .. '<dt class="doorswiki-entity-floor-spawning-label">' .. iconHtml
        .. '[[' .. name .. ']]' .. marker .. '</dt><dd class="doorswiki-entity-floor-spawning-value">'
        .. label .. '</dd></div>'
        .. '<span class="ext-floatingui-content">' .. tooltip .. '</span>'
        .. '</div>'
end

local function renderFloors(frame, page)
    local entity = data.entities[page] or {}
    local out = { '<dl class="doorswiki-entity-floor-spawning">' }
    for _, name in ipairs(data.floors) do
        local entry = findEntry(entity.floors, name) or findEntry(entity.locations, name)
        local state
        if name == 'Floor 3' then
            state = 'unknown'
        else
            state = entry and 'yes' or 'no'
        end
        local note = entry and entryTooltip(entry) or ''
        out[#out + 1] = item(name, state, FLOOR_ICONS[name], page, note)
    end
    out[#out + 1] = '</dl>'
    out[#out + 1] = styles(frame)
    return table.concat(out, '\n')
end

local function renderVisions(frame, page)
    local entity = data.entities[page] or {}
    local out = { '<dl class="doorswiki-entity-floor-spawning">' }
    for _, name in ipairs(data.visionNames or {}) do
        local entry = findEntry(entity.visions, name)
        local note = entry and entryTooltip(entry) or ''
        out[#out + 1] = item(name, entry and 'yes' or 'no', nil, page, note)
    end
    out[#out + 1] = '</dl>'
    out[#out + 1] = styles(frame)
    return table.concat(out, '\n')
end

local function renderLocations(frame, page)
    local entity = data.entities[page] or {}
    local out = { '<div id="utglist "><div class="utglist-inner locationlist fourcolslist" style="flex-wrap: wrap; justify-content: center; row-gap:5px; column-gap:10px; ">' }
    local icons = {}
    for _, name in ipairs(entity.locations or {}) do
        icons[#icons + 1] = icon(frame, entryName(name), 'Floor', lookupImage(entryName(name), 'Floor'))
    end
    if #icons == 0 then
        out[#out + 1] = 'No result'
    else
        for _, rendered in ipairs(icons) do
            out[#out + 1] = rendered
        end
    end
    out[#out + 1] = '</div></div>'
    out[#out + 1] = '<templatestyles src="List/styles.css"/>'
    return table.concat(out, '\n')
end

function p.main(frame)
    local page = currentPage(frame)
    local out = { '<tabber>' }
    out[#out + 1] = '|-|Floors='
    out[#out + 1] = renderFloors(frame, page)
    out[#out + 1] = '|-|Visions='
    out[#out + 1] = renderVisions(frame, page)
    out[#out + 1] = '</tabber>'
    -- Extension tags inside #invoke output need preprocessing.
    return frame:preprocess(table.concat(out, '\n'))
end

function p.floors(frame)
    return renderFloors(frame, currentPage(frame))
end

function p.visions(frame)
    return renderVisions(frame, currentPage(frame))
end

return p