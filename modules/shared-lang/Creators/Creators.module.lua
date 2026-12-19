-- from utgwiki, Module:Creators
local p = {}

function p.categories(frame)
    local thing = frame.args[1] or ''
    local creators = frame.args[2] or ''

    -- Strip HTML tags that should not contribute to categories
    creators = creators:gsub("<small>.-</small>", "")
    creators = creators:gsub("<sup>.-</sup>", "")
    creators = creators:gsub("<ref.->.-</ref>", "")
    creators = creators:gsub("<ref.->", "")

    -- Normalize separators
    -- &comma; is used by DPL as a literal comma separator
    creators = creators:gsub("&comma;", "<br>")
    creators = creators:gsub(",", "<br>")
    creators = creators:gsub("&nbsp;", " ")
    creators = creators:gsub("\194\160", " ") 

    -- Remove bold/italic wiki formatting
    creators = creators:gsub("'''", "")
    creators = creators:gsub("''", "")

    -- Convert line breaks to <br>
    creators = creators:gsub("\r\n", "<br>")
    creators = creators:gsub("\n", "<br>")

    -- Remove list markers from the beginning of entries
    creators = creators:gsub("<br>%s*[%*%-]%s*", "<br>")
    creators = creators:gsub("^%s*[%*%-]%s*", "")

    -- Split into individual names
    local list = mw.text.split(creators, "<br>")
    local cats = {}

    for _, name in ipairs(list) do
        name = mw.text.trim(name)

        -- Strip remaining formatting
        name = name:gsub("'''", "")
        name = name:gsub("''", "")

        -- Strip spaces
        name = name:gsub("&nbsp;", " ")
        name = name:gsub("\194\160", " ")

        -- Strip [[link|label]]
        name = name:gsub("%[%[([^|%]]-)|([^%]]-)%]%]", "%2")

        -- Strip [[link]]
        name = name:gsub("%[%[([^%]]-)%]%]", "%1")

        -- Remove list markers
        name = name:gsub("^%s*[%*%-]%s*", "")
        name = mw.text.trim(name)

        if name ~= "" then
            table.insert(cats, string.format('[[Category:%s %s]]', name, thing))
        end
    end

    return table.concat(cats, "\n")
end

return p