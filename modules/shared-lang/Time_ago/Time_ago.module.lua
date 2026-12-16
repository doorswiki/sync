-- Implement [[Template:Time ago]]

local numberSpell, yesno  -- lazy load

function numberSpell(arg)
	numberSpell = require('Module:NumberSpell')._main
	return numberSpell(arg)
end

function yesno(arg)
	yesno = require('Module:Yesno')
	return yesno(arg)
end

local p = {}

-- International month names
local monthNames = {
    -- Polish (pl)
    ['stycznia'] = 1,
    ['lutego'] = 2,
    ['marca'] = 3,
    ['kwietnia'] = 4,
    ['maja'] = 5,
    ['czerwca'] = 6,
    ['lipca'] = 7,
    ['sierpnia'] = 8,
    ['września'] = 9,
    ['wrzesnia'] = 9,
    ['października'] = 10,
    ['pazdziernika'] = 10,
    ['listopada'] = 11,
    ['grudnia'] = 12,

    -- German (de)
    ['januar'] = 1,
    ['februar'] = 2,
    ['märz'] = 3,
    ['maerz'] = 3,
    ['marz'] = 3,
    ['april'] = 4,
    ['mai'] = 5,
    ['juni'] = 6,
    ['juli'] = 7,
    ['august'] = 8,
    ['september'] = 9,
    ['oktober'] = 10,
    ['november'] = 11,
    ['dezember'] = 12,

    -- French (fr)
    ['janvier'] = 1,
    ['février'] = 2,
    ['fevrier'] = 2,
    ['mars'] = 3,
    ['avril'] = 4,
    ['mai'] = 5,
    ['juin'] = 6,
    ['juillet'] = 7,
    ['août'] = 8,
    ['aout'] = 8,
    ['septembre'] = 9,
    ['octobre'] = 10,
    ['novembre'] = 11,
    ['décembre'] = 12,
    ['decembre'] = 12,

    -- Spanish (es)
    ['enero'] = 1,
    ['febrero'] = 2,
    ['marzo'] = 3,
    ['abril'] = 4,
    ['mayo'] = 5,
    ['junio'] = 6,
    ['julio'] = 7,
    ['agosto'] = 8,
    ['septiembre'] = 9,
    ['setiembre'] = 9,
    ['octubre'] = 10,
    ['noviembre'] = 11,
    ['diciembre'] = 12,

    -- Portuguese (pt)
    ['janeiro'] = 1,
    ['fevereiro'] = 2,
    ['março'] = 3,
    ['marco'] = 3,
    ['abril'] = 4,
    ['maio'] = 5,
    ['junho'] = 6,
    ['julho'] = 7,
    ['agosto'] = 8,
    ['setembro'] = 9,
    ['outubro'] = 10,
    ['novembro'] = 11,
    ['dezembro'] = 12
}

local function normalizeDate(date)
    date = mw.text.trim(date)

    -- Chinese and Japanese dates:
    -- 2024年8月30日
    local year, month, day = date:match(
        '^(%d%d%d%d)年(%d%d?)月(%d%d?)日$'
    )

    if year then
        return string.format(
            '%04d-%02d-%02d',
            tonumber(year),
            tonumber(month),
            tonumber(day)
        )
    end

    -- European dates:
    -- 30 sierpnia 2024
    -- 30. August 2024
    -- 30 août 2024
    -- 30 de agosto de 2024

    local dayNumber, monthName, yearNumber = date:match(
        '^(%d%d?)%.?%s+(.+)%s+(%d%d%d%d)$'
    )

    if not dayNumber then
        return date
    end

    monthName = mw.ustring.lower(monthName)

    -- Remove Spanish and Portuguese date connectors.
    monthName = monthName:gsub('^de%s+', '')
    monthName = monthName:gsub('%s+de$', '')

    local monthNumber = monthNames[monthName]

    if not monthNumber then
        return date
    end

    return string.format(
        '%04d-%02d-%02d',
        tonumber(yearNumber),
        monthNumber,
        tonumber(dayNumber)
    )
end

-- Table to convert entered text values to numeric values.
local timeText = {
	['seconds'] = 1,
	['minutes'] = 60,
	['hours'] = 3600,
	['days'] = 86400,
	['weeks'] = 604800,
	['months'] = 2629800,  -- 365.25 * 24 * 60 * 60 / 12
	['years'] = 31557600
}

-- Table containing tables of possible units to use in output.
local timeUnits = {
	[1] = { 'second', 'seconds', "second's", "seconds'" },
	[60] = { 'minute', 'minutes', "minutes'", "minutes'" },
	[3600] = { 'hour', 'hours', "hour's", "hours'" },
	[86400] = { 'day', 'days', "day's", "days'" },
	[604800] = { 'week', 'weeks', "week's", "weeks'", unit = 'w' },
	[2629800] = { 'month', 'months', "month's", "months'", unit = 'm'  },
	[31557600] = { 'year', 'years', "year's", "years'", unit = 'y'  }
}

function p._main( args )
	-- Initialize variables
	local lang = mw.language.getContentLanguage()
	local auto_magnitude_num
	local min_magnitude_num
	local magnitude = args.magnitude
	local min_magnitude = args.min_magnitude
	local purge = args.purge

	-- Add a purge link if something (usually "yes") is entered into the purge parameter
	if purge then
		purge = ' <span class="plainlinks">([' .. mw.title.getCurrentTitle():fullUrl('action=purge') .. ' purge])</span>'
	else
		purge = ''
	end

	-- Check that the entered timestamp is valid. If it isn't, then give an error message.
	local dateInput = normalizeDate(args[1])
	
	local success, inputTime = pcall(lang.formatDate, lang, 'xnU', dateInput)
	
	if not success then
		return '<strong class="error">Error: first parameter cannot be parsed as a date or time.</strong>'
	end

	-- Store the difference between the current time and the inputted time, as well as its absolute value.
	local timeDiff = lang:formatDate( 'xnU' ) - inputTime
	local absTimeDiff = math.abs( timeDiff )

	if magnitude then
		auto_magnitude_num = 0
		min_magnitude_num = timeText[magnitude]
	else
		-- Calculate the appropriate unit of time if it was not specified as an argument.
		local autoMagnitudeData = {
			{ factor = 2, amn = 31557600 },
			{ factor = 2, amn = 2629800 },
			{ factor = 2, amn = 86400 },
			{ factor = 2, amn = 3600 },
			{ factor = 2, amn = 60 }
		}
		for _, t in ipairs( autoMagnitudeData ) do
			if absTimeDiff / t.amn >= t.factor then
				auto_magnitude_num = t.amn
				break
			end
		end
		auto_magnitude_num = auto_magnitude_num or 1
		if min_magnitude then
			min_magnitude_num = timeText[min_magnitude]
		else
			min_magnitude_num = -1
		end
	end

	if not min_magnitude_num then
		-- Default to seconds if an invalid magnitude is entered.
		min_magnitude_num = 1
	end

	local result_num
	local magnitude_num = math.max( min_magnitude_num, auto_magnitude_num )
	local unit = timeUnits[magnitude_num].unit
	if unit and absTimeDiff >= 864000 then
		local Date = require('Module:Date')._Date
		local input = lang:formatDate('Y-m-d H:i:s', dateInput)  -- Date needs a clean date
		input = Date(input)
		if input then
			local id
			if input.hour == 0 and input.minute == 0 then
				id = 'currentdate'
			else
				id = 'currentdatetime'
			end
			result_num = (Date(id) - input):age(unit)
		end
	end
	result_num = result_num or math.floor ( absTimeDiff / magnitude_num )

	local punctuation_key, suffix
	if timeDiff >= 0 then -- Past
		if result_num == 1 then
			punctuation_key = 1
		else
			punctuation_key = 2
		end
		if args.ago == '' then
			suffix = ''
		else
			suffix = ' ' .. (args.ago or 'ago')
		end
	else -- Future
		if args.ago == '' then
			suffix = ''
			if result_num == 1 then
				punctuation_key = 1
			else
				punctuation_key = 2
			end
		else
			suffix = ' time'
			if result_num == 1 then
				punctuation_key = 3
			else
				punctuation_key = 4
			end
		end
	end
	local result_unit = timeUnits[ magnitude_num ][ punctuation_key ]

	-- Convert numerals to words if appropriate.
	local spell_out = args.spellout
	local spell_out_max = tonumber(args.spelloutmax)
	local result_num_text
	if spell_out and (
		( spell_out == 'auto' and 1 <= result_num and result_num <= 9 and result_num <= ( spell_out_max or 9 ) ) or
		( yesno( spell_out ) and 1 <= result_num and result_num <= 100 and result_num <= ( spell_out_max or 100 ) )
		)
	then
		result_num_text = numberSpell( result_num )
	else
		result_num_text = tostring( result_num )
	end
	
	-- numeric or string
	local numeric_out = args.numeric
	local result = ""
	if numeric_out then
		result = tostring( result_num )
	else
		result = result_num_text .. ' ' .. result_unit .. suffix -- Spaces for suffix have been added in earlier.
	end

	return result .. purge
end

function p.main( frame )
	local args = require( 'Module:Arguments' ).getArgs( frame, {
		valueFunc = function( k, v )
			if v then
				v = v:match( '^%s*(.-)%s*$' ) -- Trim whitespace.
				if k == 'ago' or v ~= '' then
					return v
				end
			end
			return nil
		end,
		wrappers = 'Template:Time ago'
	})
	return p._main( args )
end

return p