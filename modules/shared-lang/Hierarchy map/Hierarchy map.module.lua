-- Usage: {{#invoke:System map|main|main1=Stanton|main2=Hurston|...}}
-- Main entries: mainN, mainN-image, mainN-link, subtitleN.
-- Child entries: subN-M, subN-Mimage, subN-M-link, subN-Msubtitle.

local p = {}

local function trim(value)
    if value == nil then return nil end
    value = mw.text.trim(tostring(value))
    if value == '' then return nil end
    return value
end

local function escapeHtml(value)
    value = tostring(value or '')
    value = value:gsub('&', '&amp;')
    value = value:gsub('<', '&lt;')
    value = value:gsub('>', '&gt;')
    value = value:gsub('"', '&quot;')
    value = value:gsub("'", '&#39;')
    return value
end

local function getArg(args, key)
    return trim(args[key])
end

local function sortedNumbers(numbers)
    table.sort(numbers, function(a, b) return a < b end)
    return numbers
end

local function collectIndexes(args, pattern)
    local found = {}
    for key, value in pairs(args) do
        if trim(value) then
            local index = tostring(key):match(pattern)
            if index then found[tonumber(index)] = true end
        end
    end
    local indexes = {}
    for index in pairs(found) do table.insert(indexes, index) end
    return sortedNumbers(indexes)
end

local function collectMainIndexes(args)
    return collectIndexes(args, '^main(%d+)$')
end

local function collectChildIndexes(args, parentIndex)
    return collectIndexes(args, '^sub' .. tostring(parentIndex) .. '%-(%d+)$')
end

local function makeLink(frame, target, display)
    target = trim(target)
    display = trim(display) or target
    if not target or not display then return escapeHtml(display or '') end
    -- preprocess lets MediaWiki resolve page names and render the link normally.
    return frame:preprocess('[[' .. target .. '|' .. display .. ']]')
end

local function makeImage(frame, filename, size, imageClass)
    filename = trim(filename)
    if not filename then return nil end

    filename = filename:gsub('^[Ff]ile:', '')
    filename = filename:gsub('^[Ii]mage:', '')
    filename = trim(filename)
    if not filename then return nil end

    imageClass = trim(imageClass)
    if imageClass then
        local classes = {}
        for class in imageClass:gmatch('[%w_-]+') do
            table.insert(classes, class)
        end
        imageClass = #classes > 0 and table.concat(classes, ' ') or nil
    end

    local options = tostring(size) .. 'px|link=|alt='
    if imageClass then
        options = options .. '|class=' .. imageClass
    end

    return frame:preprocess(
        '[[File:' .. filename .. '|' .. options .. ']]'
    )
end

local function renderNode(frame, args, mainIndex, childIndex, isCentral)
    local isChild = childIndex ~= nil
    local key, name, imageKey, linkKey, subtitleKey

    if isChild then
        key = 'sub' .. mainIndex .. '-' .. childIndex
        name = getArg(args, key)
        imageKey = key .. 'image'
        linkKey = key .. '-link'
        subtitleKey = key .. 'subtitle'
    else
        key = 'main' .. mainIndex
        name = getArg(args, key)
        imageKey = key .. '-image'
        linkKey = key .. '-link'
        subtitleKey = 'subtitle' .. mainIndex
    end
    if not name then return '' end

    local imageClassKey = isChild
	    and (key .. 'imageClass')
	    or (key .. '-imageClass')
	
	local image = makeImage(
	    frame,
	    getArg(args, imageKey),
	    isChild and 18 or 28,
	    getArg(args, imageClassKey)
	)
	
	local linkTarget = getArg(args, linkKey) or name
	local subtitle = getArg(args, subtitleKey)
    local classes = { 't-hierarchy-map__item', isChild and 't-hierarchy-map__item--sub' or 't-hierarchy-map__item--main' }
    if isCentral then table.insert(classes, 't-hierarchy-map__item--central') end
    local children = (not isChild) and collectChildIndexes(args, mainIndex) or {}
    if #children > 0 then table.insert(classes, 't-hierarchy-map__item--has-children') end

    local out = {}
    table.insert(out, '<li class="' .. table.concat(classes, ' ') .. '">')
    table.insert(out, '<span class="t-hierarchy-map__node">')
    table.insert(out, '<span class="t-hierarchy-map__glyph' .. (image and ' t-hierarchy-map__glyph--image' or '') .. '">')
    if image then
        table.insert(out, image)
    else
        table.insert(out, '<span class="t-hierarchy-map__disc" aria-hidden="true"></span>')
    end
    table.insert(out, '</span>')
    table.insert(out, '<span class="t-hierarchy-map__label">')
    table.insert(out, '<span class="t-hierarchy-map__name">' .. makeLink(frame, linkTarget, name) .. '</span>')
    if subtitle then
        table.insert(out, '<span class="t-hierarchy-map__desig">' .. escapeHtml(subtitle) .. '</span>')
    end
    table.insert(out, '</span></span>')

    if #children > 0 then
        table.insert(out, '<ul class="t-hierarchy-map__children">')
        for _, childIndexValue in ipairs(children) do
            table.insert(out, renderNode(frame, args, mainIndex, childIndexValue, false))
        end
        table.insert(out, '</ul>')
    end
    table.insert(out, '</li>')
    return table.concat(out)
end

function p.main(frame)
    -- For a direct {{#invoke:...}}, arguments are on this frame. Do NOT replace
    -- them with frame:getParent().args: the parent is the page frame and is empty.
    local args = frame.args or {}

    -- Also support invocation through a wrapper template by falling back to its
    -- parent arguments only when this frame has no mainN arguments of its own.
    if #collectMainIndexes(args) == 0 and frame:getParent() then
        local parentArgs = frame:getParent().args or {}
        if #collectMainIndexes(parentArgs) > 0 then args = parentArgs end
    end

    local indexes = collectMainIndexes(args)
    if #indexes == 0 then
        return '<div class="t-hierarchy-map-error">No system map entries were provided. Check that the invocation uses ordinary pipes (<code>|</code>) and includes arguments such as <code>main1</code> and <code>main2</code>.</div>'
    end
    
    local styles = mw.getCurrentFrame():extensionTag({
		name = 'templatestyles',
		args = { src = 'Module:Hierarchy map/styles.css' },
	})

    local out = {
        '<div class="t-hierarchy-map">',
        '<div class="t-hierarchy-map__scroll">',
        '<ul class="t-hierarchy-map__rail">'
    }
    for position, index in ipairs(indexes) do
        table.insert(out, renderNode(frame, args, index, nil, position == 1))
    end
    table.insert(out, '</ul></div></div>')
    return styles .. table.concat(out)
end

return p