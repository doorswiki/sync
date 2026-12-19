-- Module:LinkList
-- Shared logic for the Main / See also / For templates: each auto-links its
-- positional parameters. {{Main|A|B|C}} renders [[A]], [[B]], [[C]].
-- A parameter that already contains a link is left as-is (no doubled brackets).
-- forSee lists from parameter 2, for the For template's "other uses" text.

local p = {}

local function link( s )
    s = mw.text.trim( tostring( s or '' ) )
    if s == '' then
        return ''
    end
    if mw.ustring.find( s, '[', 1, true ) then
        return s
    end
    return '[[' .. s .. ']]'
end

local function list( frame, first )
    local args = frame.args
    if args[ first ] == nil then
        -- invoked without params from a wrapper template: take the params of the caller
        local parent = frame:getParent()
        if parent and parent.args and parent.args[ first ] ~= nil then
            args = parent.args
        end
    end
    local parts = {}
    for i = first, 30 do
        local v = args[ i ]
        if v == nil then
            break
        end
        v = link( v )
        if v ~= '' then
            parts[ #parts + 1 ] = v
        end
    end
    return table.concat( parts, ', ' )
end

function p.main( frame )
    return list( frame, 1 )
end

-- forSee: the For template's first parameter is the "other uses" text (unlinked),
-- so the link list starts at parameter 2.
function p.forSee( frame )
    return list( frame, 2 )
end

return p