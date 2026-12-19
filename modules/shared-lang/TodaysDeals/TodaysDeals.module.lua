-- [[Module:TodaysDeals]]
-- Displays today's deals at [[Item Skins#Today's Deals]]
-- and deals history at [[Item Skins/Today's Deals History]]

-- CSS - [[Template:TodaysDeals/styles.css]]

local p = {}

-- Imports
local skinsData = mw.loadData('Module:ItemSkinsData')
local dealsData = mw.loadData('Module:TodaysDealsData')
local img       = require('Module:Image').image
local color     = require('Module:Color').render
local obj       = require('Module:Object').build

-- Locals
local function getSkinPrice(item, skin)
	local skins = skinsData[item]
	if not skins then
		return 0
	end

	for _, entry in ipairs(skins) do
		if entry.name == skin then
			return entry.knobs or 0
		end
	end

	return 0
end

local function getSkinColor(item, skin)
	local skins = skinsData[item]
	if not skins then
		return '#fff'
	end

	for _, entry in ipairs(skins) do
		if entry.name == skin then
			return entry.color or '#fff'
		end
	end

	return '#fff'
end

local function formatDate(deal)
	local iso = string.format('%04d-%02d-%02d', deal.year, deal.month, deal.day)
	return mw.getContentLanguage():formatDate('j F Y', iso)
end

local function renderSkin(skinData)
	if not skinData or not skinData.item or not skinData.skin then
		return table.concat({
			'<div class="td-skin" style="--item-color:#fff">',
				'<div class="td-skin-header">',
					'<div class="td-skin-item"></div>',
					'<div class="td-skin-cost"></div>',
				'</div>',
				'<div class="td-skin-icon">[[File:Placeholder.png|150px|link=]]</div>',
				'<div class="td-skin-name"></div>',
			'</div>',
		})
	end

	local item, skin = skinData.item, skinData.skin
	local cost = getSkinPrice(item, skin)
	local itemColor = getSkinColor(item, skin)

	return table.concat({
		'<div class="td-skin" style="--item-color:' .. itemColor .. '">',
			'<div class="td-skin-header">',
				'<div class="td-skin-item">' .. obj(item) .. '</div>',
				'<div class="td-skin-cost">' .. color('Knob', cost) .. '</div>',
			'</div>',
			'<div class="td-skin-icon">[[File:' .. item .. ' skin ' .. skin .. ' icon.png|150px]]</div>',
			'<div class="td-skin-name">[[Item Skins#' .. item .. ' ' .. skin .. '|' .. skin .. ']]</div>',
		'</div>',
	})
end

local function renderEntry(deal, fallbackDate)
	local totalCost = 0
	local cards = {}

	for i = 1, 8 do
		local skinData = deal and deal.skins and deal.skins[i]
		if skinData and skinData.item and skinData.skin then
			totalCost = totalCost + getSkinPrice(skinData.item, skinData.skin)
		end
		cards[#cards+1] = renderSkin(skinData)
	end

	local dateStr = formatDate(deal or fallbackDate)
	local totalStr = deal and obj('Knobs', { text = totalCost }) or 'Missing data'

	return table.concat({
		'<div class="td-entry">',
			'<div class="td-stats">',
				'<div class="td-date">' .. dateStr .. '</div>',
				'<div class="td-total">' .. totalStr .. '</div>',
			'</div>',
			'<div class="td-skins">',
				table.concat(cards, '\n'),
			'</div>',
		'</div>',
	}, '\n')
end

local function generateTodaysDealsHistory()
	local entries = {}
	for _, deal in ipairs(dealsData) do
		entries[#entries+1] = renderEntry(deal)
	end

	return table.concat({
		'<templatestyles src="TodaysDeals/styles.css" />',
		'<div class="todays-deals">',
			'<div class="doorswiki-page-actions">[[Module:TodaysDeals|source]] • [[Module:TodaysDealsData|data]]</div>',
			table.concat(entries, '\n'),
		'</div>',
	}, '\n')
end

local function generateTodaysDeals()
	-- Offset for 20:00 UTC
	local now = os.date('!*t', os.time() - 20 * 3600)

	local current
	for _, deal in ipairs(dealsData) do
		if deal.year == now.year and deal.month == now.month and deal.day == now.day then
			current = deal
			break
		end
	end

	return table.concat({
		'<templatestyles src="TodaysDeals/styles.css" />',
		'<div class="todays-deals' .. (current and '' or ' td-missing') .. '">',
			'<div class="doorswiki-page-actions">[[Module:TodaysDeals|source]] • [[Module:TodaysDealsData|data]]</div>',
			renderEntry(current, now),
		'</div>',
	}, '\n')
end

function p.main(frame)
	if frame.args[1] == 'today' then
		return frame:preprocess(generateTodaysDeals())
	else
		return frame:preprocess(generateTodaysDealsHistory())
	end
end

return p