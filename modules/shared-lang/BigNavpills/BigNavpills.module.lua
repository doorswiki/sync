local mArguments --initialize lazily
local p = {}


-- Returns a table containing the numbers of the arguments that exist
-- for the specified prefix. For example, if the prefix was 'data', and
-- 'data1', 'data2', and 'data5' exist, it would return {1, 2, 5}.
local function getArgNums(prefix, args)
	local nums = {}
	for k, v in pairs(args) do
		local num = tostring(k):match('^' .. prefix .. '([1-9]%d*)$')
		if num then table.insert(nums, tonumber(num)) end
	end
	table.sort(nums)
	return nums
end


--Implements {{Navpills}} from the frame
function p.navpills(frame)
	mArguments = require('Module:Arguments')
	return p._navpills(mArguments.getArgs(frame), frame)
end

function p._navpills(args, frame)
	if not args then
		return 'Missing arguments'
	end

	local html = mw.html.create('div')
		:addClass('template-navpills')
		:attr('role', 'navigation')

	-- Add optional extra class from unnamed first parameter
	if args[1] and args[1] ~= '' then
		html:addClass(args[1])
	end

	for i, _ in ipairs(getArgNums('page', args)) do
		if not args['page' .. i] then return end
		local num = tostring(i)
		local navpill = mw.html.create('div')
			:addClass('template-navpill')
			:attr('data-page-link', args['page' .. num])

		if args['image' .. i] then
			navpill:tag('div')
				:addClass('template-navpill-background')
				:wikitext(string.format(
					'[[File:%s|x480px|link=%s]]',
					args['image' .. num],
					args['page' .. num]
				))
		end

		local desc = args['desc' .. num] or frame:preprocess('{{GETSHORTDESC:' .. args['page' .. num] .. '}}')

		local page = args['page' .. num]
		local label = args['text' .. num] or page
		local linkWikitext
		
		if page:match('^https?://') then
			linkWikitext = string.format('[%s %s]', page, label)
		else
			linkWikitext = string.format('[[%s|%s]]', page, label)
		end
			
		navpill:wikitext(string.format(
			'<div class="template-navpill-text"><big>%s</big>%s</div>',
			linkWikitext,
			desc
		))
	
		html:node(navpill)
	end

	return mw.getCurrentFrame():extensionTag{
		name = 'templatestyles',
		args = { src = 'Module:BigNavpills/styles.css' }
	} .. tostring(html)
end


return p