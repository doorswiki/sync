local p = {}
local getArgs = require("Module:Arguments").getArgs

function p.main(frame)
	local frm = mw.getCurrentFrame()
	local args = getArgs(frame)

	local audiotable = mw.html.create("div"):addClass("flexbox-container")

	local container = mw.html.create("div")
		:addClass("container")

	local i = 1
	while args[i] do
		container:node(frm:preprocess(args[i]))
		i = i + 1
	end

	audiotable:node(container)

	return audiotable
end

return p