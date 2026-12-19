-- [[Module:ModifierList]]

-- Used for:
-- Generating complete modifiers list on [[Modifiers]] & [[Modifiers/List]]
-- Displaying select modifeirs via [[Template:ModifierAuto]]

-- Operates under [[Module:ModifierData]]

-- Styles found at
-- [[Template:Modifier/styles.css]]
-- [[Template:Color/styles.css]]

-- JavaScript for interactiveness
-- [[MediaWiki:Gadget-InteractiveModifiers.js]]

local p = {}

-- Imports
local modifierData = require('Module:ModifierData')
local objectData   = require('Module:ObjectData')
local obj       	= require('Module:Object').build
local image        = require('Module:Image').image
local color        = require('Module:Color').render
local colorClass   = require('Module:Color').colorClass

-- Locals
local current = {
	'Challenge',
	'Highlight',
	'Random',
	'Normal',
	'Player',
	'Entity'
}

local other = {
	'Testing',
	'Removed',
	'Upcoming',
	'Scrapped',
}

local function formatKnobs(knobs)
	if knobs == nil then
		return image('Knob', 35) .. 'N/A'
	elseif knobs == false then
		return image('No Knobs', 40) .. 'OFF'
	elseif knobs < 0 then
		return image('Knob', 35) .. knobs .. '%'
	end

	return image('Knob', 35) .. '+' .. knobs .. '%'
end

local function getCurrentCount()
	local count = 0

	for _, modifierType in ipairs(current) do
		count = count + #(modifierData[modifierType] or {})
	end

	return count
end

local function buildModifier(modifier, grouped)
	local object = objectData[modifier.title]

	local left = {
		'<div class="modifier-left">' ..
		'<div class="modifier-knobs' .. (modifier.knobs and modifier.knobs >= 0 and ' modifier-knobs-positive' or '') .. '">' ..
			formatKnobs(modifier.knobs) ..
		'</div>'
	}

	local extra = {}
	if not modifier.rift then
		extra[#extra+1] =
			'<div class="modifier-no-rift">' ..
				image('No Rift', 40) ..
			'</div>'
	end
	if not modifier.progress then
		extra[#extra+1] =
			'<div class="modifier-no-progress">' ..
				image('No Progress', 40) ..
			'</div>'
	end
	if #extra > 0 then
		left[#left+1] =
			'<div class="modifier-extra">' ..
				table.concat(extra) ..
			'</div>'
	end

	left[#left+1] = '</div>'

	local middle = {
		'<div class="modifier-middle">' ..
			'<div class="modifier-title">' ..
				color(modifier.title) ..
			'</div>' ..
			'<div class="modifier-description">' ..
				modifier.description ..
			'</div>'
	}

	if modifier.exclusive then
		middle[#middle+1] =
			'<div class="modifier-floors">' ..
				obj(modifier.exclusive, {size=24}) .. ' exclusive' ..
			'</div>'
	end

	middle[#middle+1] = '</div>'

	local right = ''
	if modifier.requirements then
		right =
			'<div class="modifier-right">' ..
				'<div class="modifier-label">Requirement</div>' ..
				'<div class="modifier-requirement">' ..
					table.concat(modifier.requirements, '<br>') ..
				'</div>' ..
			'</div>'
	end
	
	local bottom = ''
	if modifier.reason then
		bottom =
			'<div class="modifier-bottom">' ..
				'<div class="modifier-label">Reason:</div>' ..
				'<div class="modifier-reason">' .. modifier.reason .. '</div>' ..
			'</div>'
	end

	return table.concat({
		'<div class="modifier ' .. (object and colorClass(object.color) or '') .. '">',
			'<div class="modifier-top">',
				grouped and '<div class="modifier-connector"></div><div class="modifier-connector-branch"></div>' or '',
				table.concat(left),
				table.concat(middle),
				right,
			'</div>',
			bottom,
		'</div>'
	})
end

local function buildModifiers(modifiers)
	local out = {}
	local group

	for _, modifier in ipairs(modifiers) do
		if modifier.group == 'start' then
			if group then
				group[#group+1] = '</div>'
				out[#out+1] = table.concat(group)
			end

			group = {
				'<div class="modifier-group">',
				buildModifier(modifier, true)
			}

		elseif group then
			group[#group+1] = buildModifier(modifier, true)

			if modifier.group == 'end' then
				group[#group+1] = '</div>'
				out[#out+1] = table.concat(group)
				group = nil
			end

		else
			out[#out+1] = buildModifier(modifier)
		end
	end

	if group then
		group[#group+1] = '</div>'
		out[#out+1] = table.concat(group)
	end

	return table.concat(out, '\n')
end

local function buildCategory(modifierType)
	local modifiers = modifierData[modifierType] or {}

	if #modifiers == 0 then return '' end

	return table.concat({
		'<div class="modifiers-category-title">' ..
			string.upper(modifierType) .. ' (' .. #modifiers .. ')' ..
		'</div>',
		'<div class="modifiers-category">' ..
			buildModifiers(modifiers) ..
		'</div>'
	}, '\n')
end

local function buildCategoryWrapper(modifierTypes)
	local out = {
		'<div class="modifiers-category-wrapper">'
	}

	for _, modifierType in ipairs(modifierTypes) do
		out[#out+1] = buildCategory(modifierType)
	end

	out[#out+1] = '</div>'

	return table.concat(out, '\n')
end

local function generateModifierAuto(frame)
	local requested = {}

	for _, title in ipairs(frame:getParent().args) do
		title = mw.text.trim(title)

		if title ~= '' then
			requested[title] = true
		end
	end

	local modifiers = {}

	for _, modifierType in ipairs(current) do
		for _, modifier in ipairs(modifierData[modifierType] or {}) do
			if requested[modifier.title] then
				modifiers[#modifiers+1] = modifier
			end
		end
	end

	for _, modifierType in ipairs(other) do
		for _, modifier in ipairs(modifierData[modifierType] or {}) do
			if requested[modifier.title] then
				modifiers[#modifiers+1] = modifier
			end
		end
	end

	local out = {
		'<templatestyles src="Modifier/styles.css" />' ..
		'<templatestyles src="Color/styles.css" />' ..
		'<div class="modifiers-auto-edit">' ..
			'[[Module:ModifierList|source]] • [[Module:ModifierData|data]]' ..
		'</div>' ..
		'<div class="modifiers-list modifiers-list-auto max-height-remover">' ..
			'<div class="modifiers-category">' ..
				buildModifiers(modifiers) ..
			'</div>' ..
		'</div>'
	}

	return table.concat(out, '\n')
end

local function generateModifierList()
	local out = {
		'<templatestyles src="Modifier/styles.css" />' ..
		'<templatestyles src="Color/styles.css" />' ..
		'<div class="modifiers-list">' ..
			'<span class="modifiers-page-actions">' ..
				'[[Modifiers/List|view]] • [[Talk:Modifiers/List|talk]] • [[Module:ModifierList|source]] • [[Module:ModifierData|data]]' ..
			'</span>' ..
			'<div class="modifiers-title">' ..
				image('Modifiers', 35) .. ' Modifiers' ..
			'</div>' ..
			'<div class="modifiers-subtitle">Below is a list of all current (' ..
				'<b>' .. getCurrentCount() .. '</b>' ..
				'), removed and upcoming modifiers</div>' ..
			'<tabber>' ..
			'Current=' ..
			buildCategoryWrapper(current)
	}

	for _, modifierType in ipairs(other) do
		out[#out+1] = '|-|' .. modifierType .. '=' .. buildCategoryWrapper{modifierType}
	end

	out[#out+1] = '</tabber></div>'

	return table.concat(out, '\n')
end

function p.main(frame)
	if frame.args[1] == 'ModifierAuto' then
		return frame:preprocess(generateModifierAuto(frame))
	end

	return frame:preprocess(generateModifierList())
end

return p