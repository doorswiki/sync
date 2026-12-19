local p = {}

-- API
function p.copy(text)
    return '<span class="copy-button" data-copycontent="' .. mw.text.encode(text) .. '">' .. text .. '</span>'
end

-- Entry point
function p.main(frame)
    return p.copy(frame:getParent().args[1])
end

return p