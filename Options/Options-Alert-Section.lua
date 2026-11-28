local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--[[
    Every alert is one block, built by ns.AddWhoseAlertSection. The header,
    description, switch and sample are mandatory so a new alert cannot arrive half
    dressed; the rest (others' row, caption, marked row, sound, whisper) is
    optional. The frame is its own function so a section that bends the block
    still gets the four.
]]

--------------------------------------------------------------------------------
-- Section Pieces
--------------------------------------------------------------------------------

-- In the locale: they sit inside sentences a translation may want to agree with. SAMPLE_PLAYER is for a client that cannot say yet who the player is.
ns.SAMPLE_PLAYER = L["SAMPLE_PLAYER"]
ns.SAMPLE_PET = L["SAMPLE_PET"]

-- Skull: the mark a raid puts on the boss a sample line names.
ns.SAMPLE_RAID_ICON = 8

-- Read when the line is drawn, not when the panel is built.
local function PlayerName()
	return GetUnitName("player") or ns.SAMPLE_PLAYER
end

local function PlayerClass()
	local _, class = UnitClass("player")
	return class
end

-- Printed samples color players by class like a real print; the player's own part is a marker RenderSample fills in.
function ns.SamplePlayer()
	return { kind = "samplePlayer" }
end

function ns.SampleOther(class)
	return ns.PlayerPart(ns.SAMPLE_NAMES[class] or ns.SAMPLE_NAMES.WARRIOR, nil, class)
end

-- Own class's spell on the mine row, else the roster player of fallbackClass on others'; name, color and spell must agree (a mage casting Pummel does not).
function ns.SampleCaster(kind, fallbackClass)
	local spellId = ns.SAMPLE_SPELL_IDS[kind .. "_" .. (PlayerClass() or "")]
	if spellId then
		return ns.SamplePlayer(), ns.SpellPart(spellId), "mine"
	end
	return ns.SampleOther(fallbackClass), ns.SpellPart(ns.SAMPLE_SPELL_IDS[kind .. "_" .. fallbackClass]), "others"
end

--[[
    One Example line, drawn as it will arrive: PARTY and WHISPER through
    ns:BuildAnnounceMessage (the call every sent line uses), PRINT through
    ns.BuildAlertLine. Party stands in for raid since both draw alike. Built from
    the real locale format, so a reworded message cannot leave a stale example.
]]
local function RenderSampleArg(part, rich)
	if type(part) == "table" and part.kind == "samplePlayer" then
		part = ns.PlayerPart(PlayerName(), nil, PlayerClass())
	end
	return ns.RenderAlertPart(part, rich)
end

local function RenderSample(sample, formKey)
	local rich = formKey == "PRINT"
	-- A function for a line built from the player's own settings, read each time the panel draws.
	local args = type(sample.args) == "function" and sample.args() or sample.args
	local count = #args
	local rendered = {}
	for index = 1, count do
		rendered[index] = RenderSampleArg(args[index], rich)
	end

	if rich then
		return Kit.PrintedLine(ns.BuildAlertLine(string.format(L[sample.key], unpack(rendered, 1, count))))
	end
	return Kit.SentLine(formKey or "PARTY", ns:BuildAnnounceMessage(sample.key, unpack(rendered, 1, count)))
end

-- Also used by Tank Deaths' class log, which has no alert section.
ns.RenderSample = RenderSample

--------------------------------------------------------------------------------
-- Whispers
--------------------------------------------------------------------------------

-- Changing the language swaps a whisper text only while it still holds the old language's default.
local languageValues, languageSorting = {}, {}
for _, language in ipairs(ns.MESSAGE_LANGUAGES) do
	languageValues[language.locale] = language.name
	languageSorting[#languageSorting + 1] = language.locale
end

function ns.SetMessageLanguage(value)
	local current = ns.GetMessageLanguage()
	for _, kind in ipairs(ns.WHISPER_KINDS) do
		local settings = ns.GetWhisperSettings(kind)
		if settings.whisperMessage == ns.GetDefaultWhisper(kind, current) then
			settings.whisperMessage = ns.GetDefaultWhisper(kind, value)
		end
	end
	ns.db.profile.messageLanguage = value
	ns.RefreshSettings()
end

local function Trim(value)
	return (value or ""):match("^%s*(.-)%s*$")
end

local MESSAGE_CAPTION_WIDTH = 0.9
local MESSAGE_MARKER_WIDTH = 0.15
local MESSAGE_SIGN_WIDTH = 0.65
local MESSAGE_INPUT_WIDTH = Kit.ROW_WIDTH - MESSAGE_CAPTION_WIDTH - MESSAGE_MARKER_WIDTH - MESSAGE_SIGN_WIDTH
local SEND_TEST_WIDTH = 1.0

local function UnderBox(order, hidden, line)
	line.width = Kit.ROW_WIDTH - MESSAGE_CAPTION_WIDTH
	return Kit.Row(order, hidden, { Kit.Label(" ", nil, MESSAGE_CAPTION_WIDTH), line })
end

--[[
    The composer under a whisper's switch, hidden with it, in the Style Guide's
    MESSAGES order. The Example, the Too Long check and the test go through the
    builders that send (Features/Announcements.lua), with the panel's stand-ins.

    composer:
      kind      the whisper ("nova", "parry", "pet", "shield")
      values    a function returning what each token becomes in the sample,
                as plain strings or the parts a sample line takes
      tokens    the tokens line, in order: { token, locale key of what it becomes }
]]
local function AddWhisperComposer(args, prefix, order, hidden, composer)
	local function Settings()
		return ns.GetWhisperSettings(composer.kind)
	end
	local function Text()
		return Settings().whisperMessage or ""
	end
	local function Values()
		local values = {}
		for token, part in pairs(composer.values()) do
			values[token] = RenderSampleArg(part, false)
		end
		return values
	end
	local function Built()
		return ns:BuildWhisper(composer.kind, Text(), Values())
	end
	local function TooLong()
		return not hidden() and Text() ~= "" and #ns.FillWhisper(Text(), Values()) > ns.CHAT_MESSAGE_MAX_LENGTH
	end
	local function NothingToSend()
		return hidden() or Text() == ""
	end

	args[prefix .. "WhisperLanguage"] = Kit.LabelRow(order, hidden, L["MESSAGE_LANGUAGE"], {
		type = "select",
		desc = L["MESSAGE_LANGUAGE_DESCRIPTION"],
		values = languageValues,
		sorting = languageSorting,
		get = function()
			return ns.GetMessageLanguage()
		end,
		set = function(_, value)
			ns.SetMessageLanguage(value)
		end,
	})

	args[prefix .. "WhisperMessage"] = Kit.Row(order + 0.05, hidden, {
		Kit.Label(L["MESSAGE_CAPTION"], nil, MESSAGE_CAPTION_WIDTH, L["MESSAGE_CAPTION_DESCRIPTION"]),
		-- The marker every sent line leads with, drawn as the mark; like the sign-off, outside the box.
		Kit.Label(Kit.Markers(ns.TARGET_MARKER), nil, MESSAGE_MARKER_WIDTH, L["MESSAGE_SIGN_DESCRIPTION"]),
		{
			type = "input",
			name = "",
			desc = L["MESSAGE_CAPTION_DESCRIPTION"],
			width = MESSAGE_INPUT_WIDTH,
			get = function()
				return Text()
			end,
			set = function(_, value)
				Settings().whisperMessage = Trim(value)
				ns.RefreshSettings()
			end,
		},
		Kit.Label(
			Kit.Color("SEPARATOR", "// " .. L["ADDON_SHORT_NAME"]),
			nil,
			MESSAGE_SIGN_WIDTH,
			L["MESSAGE_SIGN_DESCRIPTION"]
		),
	})

	args[prefix .. "WhisperTokens"] = UnderBox(order + 0.1, hidden, {
		type = "description",
		name = function()
			local pieces = {}
			for _, token in ipairs(composer.tokens) do
				pieces[#pieces + 1] = Kit.Color("INFO", "{" .. token[1] .. "}") .. " " .. Kit.Color("HELP", L[token[2]])
			end
			return Kit.Color("HELP", L["MESSAGE_TOKENS"]) .. "  " .. table.concat(pieces, "   ")
		end,
		fontSize = "medium",
	})

	args[prefix .. "WhisperTooLong"] = UnderBox(order + 0.15, function()
		return not TooLong()
	end, Kit.WarningLine(L["MESSAGE_TOO_LONG"], TooLong))

	args[prefix .. "WhisperReset"] = Kit.ResetRow(order + 0.2, hidden, " ", L["MESSAGE_RESET_DESCRIPTION"], function()
		return Text() == ns.GetDefaultWhisper(composer.kind)
	end, function()
		Settings().whisperMessage = ns.GetDefaultWhisper(composer.kind)
	end)

	args[prefix .. "WhisperSample"] = Kit.Example(order + 0.25, NothingToSend, function()
		return Kit.SentLine("WHISPER", Built() or "")
	end)

	args[prefix .. "WhisperTestSpace"] = Kit.Spacer(order + 0.3, NothingToSend)
	args[prefix .. "WhisperTest"] = {
		type = "execute",
		name = L["MESSAGE_SEND_TEST"],
		desc = L["MESSAGE_SEND_TEST_DESCRIPTION"],
		width = SEND_TEST_WIDTH,
		order = order + 0.35,
		hidden = NothingToSend,
		func = function()
			ns:WhisperTest(Built())
		end,
	}
end

-- An extra row under the indent so it leaves with the section; getSettings returns the table holding petCheck (Features/Bad-Pets.lua runs the check).
function ns.PetCheckRow(order, rowsHidden, getSettings)
	return Kit.SubToggleRow(order, rowsHidden, {
		type = "toggle",
		name = L["PET_CHECK"],
		desc = L["PET_CHECK_DESCRIPTION"],
		get = function()
			return getSettings().petCheck
		end,
		set = function(_, value)
			getSettings().petCheck = value
			ns.RefreshSettings()
		end,
	})
end

--[[
    A whisper toggle with a cooldown beside it, and under it the whisper's
    composer. Orders step by fractions so the row and composer fit inside the
    whole numbers a caller has left: drawn after a sample at +17, the whisper
    runs 17 to 19 and the next section starts at 20.

    rowsHidden, not the tab's predicate: a switched-off section sends no whisper
    (ns:PassesAlertGates in Features/Announcements.lua), so the row goes with it.
]]
function ns.AddWhisperRow(args, prefix, order, rowsHidden, options)
	args[prefix .. "WhisperSpace"] = Kit.Spacer(order, rowsHidden)
	args[prefix .. "Whisper"] = Kit.ToggleRow(order + 0.5, {
		type = "toggle",
		name = L[options.labelKey],
		desc = L[options.descKey],
		get = options.getWhisper,
		set = function(info, value)
			options.setWhisper(info, value)
			ns.RefreshSettings()
		end,
	}, {
		control = {
			type = "select",
			desc = L[options.cooldownDescKey],
			values = ns.BuildCooldownValues(options.cooldowns),
			sorting = options.cooldowns,
			get = options.getCooldown,
			set = function(info, value)
				options.setCooldown(info, value)
				ns.RefreshSettings()
			end,
		},
		hidden = rowsHidden,
	})
	AddWhisperComposer(args, prefix, order + 0.6, function()
		return rowsHidden() or not options.getWhisper()
	end, options.composer)
end

-- Sorting comes from the ladders in Data/Data.lua.
local ANNOUNCE_VALUES = {}
for _, scope in ipairs(ns.ANNOUNCE_SCOPES) do
	ANNOUNCE_VALUES[scope] = L["ALERT_ANNOUNCE_" .. scope]
end

local RUNG_VALUES = {}
for _, rung in ipairs(ns.TARGET_RUNGS) do
	RUNG_VALUES[rung] = L["TARGET_RUNG_" .. rung]
end

--[[
    A different boss per sample line, dealt from a shuffled copy of
    ns.SAMPLE_BOSSES. Every panel is rebuilt on each repaint, so
    ns.BeginSampleDeal(key) (Options/Options.lua) makes a panel's build get the
    same names in the same order every time; they hold still while a player reads.
]]
local bossDeck = {}
local dealtByPanel = {}
local dealing, dealIndex = nil, 0

function ns.BeginSampleDeal(panelKey)
	dealtByPanel[panelKey] = dealtByPanel[panelKey] or {}
	dealing, dealIndex = dealtByPanel[panelKey], 0
end

local function DealBoss()
	if #bossDeck == 0 then
		for index, name in ipairs(ns.SAMPLE_BOSSES) do
			bossDeck[index] = name
		end
		for index = #bossDeck, 2, -1 do
			local swap = math.random(index)
			bossDeck[index], bossDeck[swap] = bossDeck[swap], bossDeck[index]
		end
	end
	return table.remove(bossDeck)
end

function ns.SampleBoss()
	if not dealing then
		return DealBoss()
	end
	dealIndex = dealIndex + 1
	if not dealing[dealIndex] then
		dealing[dealIndex] = DealBoss()
	end
	return dealing[dealIndex]
end

-- name is optional: a section whose whisper names the same boss passes the one it dealt.
function ns.SampleTarget(name)
	return ns.TargetPart(name or ns.SampleBoss(), ns.SAMPLE_RAID_ICON)
end

-- From the client, for Diagnostics' check that every ns.SAMPLE_SPELL_IDS entry resolves. Call at build time: this client's spell data is not loaded when the options files are.
function ns.SampleSpell(spellId)
	return (ns.GetSpellNameAndIcon(spellId)) or L["UNKNOWN_SPELL"]
end

-- The frame every section shares. Settings arrive as a getter because a profile switch replaces ns.db.profile.
local function AddSectionFrame(args, prefix, getSettings, order, hidden, options)
	-- A switched-off block collapses to header, description and switch, which tell a player whether to switch it back on.
	local rowsHidden = function()
		return hidden() or not getSettings().enabled
	end

	-- A sub-panel's page title already names the alert; a header would print it twice.
	if options.noHeader then
		args[prefix .. "Desc"] = Kit.Desc(L[options.descKey], order + 3, hidden)
		args[prefix .. "Space2"] = Kit.Spacer(order + 4, hidden)
	else
		Kit.Section(args, prefix, order, L[options.headerKey], L[options.descKey], hidden)
	end

	local toggle = {
		type = "toggle",
		name = L[options.enableKey],
		desc = L["ALERT_SECTION_ENABLE_DESC"],
		get = function()
			return getSettings().enabled
		end,
		set = function(_, value)
			getSettings().enabled = value
			ns.RefreshSettings()
		end,
	}
	-- The control stays drawn while the switch is off: the two read as one sentence.
	if options.control then
		toggle.width = Kit.LABEL_WIDTH
		options.control.name = ""
		options.control.width = Kit.CONTROL_WIDTH
		args[prefix .. "Toggle"] = Kit.Row(order + 5, hidden, { toggle, options.control })
	else
		toggle.width = "full"
		toggle.order = order + 5
		toggle.hidden = hidden
		args[prefix .. "Toggle"] = toggle
	end

	return rowsHidden
end

-- The speaker plays regardless of the switch: hearing a sound before turning it on is the point.
local function AddSoundRow(args, prefix, order, rowsHidden, getSettings)
	args[prefix .. "SoundRow"] = Kit.ToggleRow(order, {
		type = "toggle",
		name = L["ALERT_SOUND"],
		desc = L["ALERT_SOUND_DESC"],
		get = function()
			return getSettings().sound
		end,
		set = function(_, value)
			getSettings().sound = value
			ns.RefreshSettings()
		end,
	}, {
		control = {
			type = "select",
			desc = L["ALERT_SOUND_FILE_DESC"],
			values = ns.GetSoundValues,
			-- Picking a sound plays it, which is the other half of the preview.
			get = function()
				return getSettings().soundName
			end,
			set = function(_, value)
				getSettings().soundName = value
				ns:PlayAlertSound(value)
				ns.RefreshSettings()
			end,
		},
		preview = Kit.SoundPreview(function()
			ns:PlayAlertSound(getSettings().soundName)
		end),
		hidden = rowsHidden,
	})
end

-- The line follows one row's settings (sample.row, "mine" by default), read each draw.
local function SampleRowSettings(getSettings, sample)
	local row = getSettings()[sample.row or "mine"]
	local announce = ns.ResolveChoice(row and row.announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT)
	return row, announce
end

-- Prints the Example's line to the player alone, ticked or not, with the section's sound, so an alert can be seen and heard before choosing where it goes.
local function TrySample(sample, getSettings)
	local args = type(sample.args) == "function" and sample.args() or sample.args
	local parts = {}
	for index = 1, #args do
		local part = args[index]
		if type(part) == "table" and part.kind == "samplePlayer" then
			part = ns.PlayerPart(PlayerName(), nil, PlayerClass())
		end
		parts[index] = part
	end
	ns:PrintLine(sample.key, parts)
	local settings = getSettings()
	if settings.sound then
		ns:PlayAlertSound(settings.soundName)
	end
end

local function AddSample(args, prefix, order, hidden, sample, getSettings)
	local function SampleHidden()
		if hidden() then
			return true
		end
		local row, announce = SampleRowSettings(getSettings, sample)
		return announce == "NEVER" and not (row and row.print)
	end
	args[prefix .. "Sample"] = Kit.Example(order, SampleHidden, function()
		local _, announce = SampleRowSettings(getSettings, sample)
		return RenderSample(sample, announce == "NEVER" and "PRINT" or "PARTY")
	end)
	args[prefix .. "TryIt"] = Kit.SubRow(order + 0.5, SampleHidden, {
		{
			type = "execute",
			name = L["TRY_IT"],
			desc = L["TRY_IT_DESCRIPTION"],
			width = Kit.CONTROL_WIDTH,
			func = function()
				TrySample(sample, getSettings)
			end,
		},
	})
end

--------------------------------------------------------------------------------
-- Alert Section
--------------------------------------------------------------------------------

-- Three columns under the indent; the dropdown keeps the control width so it lines up with every dropdown above.
local PRINT_COLUMN_WIDTH = 0.75
local ROW_CAPTION_WIDTH = Kit.SUB_LABEL_WIDTH - PRINT_COLUMN_WIDTH

local function WhoseHeaderRow(order, hidden)
	return Kit.SubRow(order, hidden, {
		{ type = "description", name = " ", width = ROW_CAPTION_WIDTH },
		{
			type = "description",
			name = Kit.SubLabel(L["ALERT_PRINT_HEADER"]),
			fontSize = "medium",
			width = PRINT_COLUMN_WIDTH,
		},
		{
			type = "description",
			name = Kit.SubLabel(L["ALERT_ANNOUNCE_HEADER"]),
			fontSize = "medium",
			width = Kit.CONTROL_WIDTH,
		},
	})
end

-- The box's tooltip leads with the row's own text: the caption beside it cannot show one.
local function WhoseRow(order, hidden, getSettings, key, labelKey, descKey)
	local function Row()
		return getSettings()[key]
	end

	return Kit.SubRow(order, hidden, {
		{
			type = "description",
			name = Kit.SubLabel(L[labelKey]),
			fontSize = "medium",
			width = ROW_CAPTION_WIDTH,
		},
		{
			type = "toggle",
			name = "",
			desc = L[descKey] .. "\n\n" .. L["ALERT_PRINT_DESC"],
			width = PRINT_COLUMN_WIDTH,
			get = function()
				return Row().print
			end,
			set = function(_, value)
				Row().print = value
				ns.RefreshSettings()
			end,
		},
		{
			type = "select",
			name = "",
			desc = L["ALERT_ANNOUNCE_DESC"],
			width = Kit.CONTROL_WIDTH,
			values = ANNOUNCE_VALUES,
			sorting = ns.ANNOUNCE_SCOPES,
			get = function()
				return ns.ResolveChoice(Row().announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT)
			end,
			set = function(_, value)
				Row().announce = value
				ns.RefreshSettings()
			end,
		},
	})
end

-- Drawn in the control slot AddSectionFrame offers beside the switch (it sets name, width and order).
local function AgainstControl(getSettings)
	return {
		type = "select",
		desc = L["ALERT_AGAINST_DESC"],
		values = RUNG_VALUES,
		sorting = ns.TARGET_RUNGS,
		get = function()
			return ns.ResolveChoice(getSettings().against, ns.TARGET_RUNGS, ns.TARGET_RUNG_DEFAULT)
		end,
		set = function(_, value)
			getSettings().against = value
			ns.RefreshSettings()
		end,
	}
end

--[[
    One alert's worth of controls: the frame, the target ladder beside the
    switch, then the rows. Settings arrive as a getter because a profile switch
    replaces ns.db.profile.

    options:
      headerKey  the block's own gold header, naming the alert
      enableKey  the switch, "Enable Alerts for <thing> On" (ends on the preposition the ladder completes; noTarget drops it)
      descKey    one or two sentences between them
      sample     { key, args, row }: a locale format and stand-in args, or a function returning them; row (default "mine") picks the settings that decide the form; no Example while that row neither prints nor announces
      mineKey    the caption of the player's own row, "My <thing>"
      mineDescKey
                 optional tooltip for rows that are not simply the player's casts
      othersKey  the caption of the others' row; omit to draw one row
      othersDescKey
                 optional tooltip, the pair to mineDescKey
      captionRow optional. { labelKey, control } for a detection parameter (Cold Openers' window), via ns.OptionsSubCaptionRow
      noSound    optional. Draw no sound row
      extraRow   optional. function(args, order, rowsHidden): rows under the indent between the filters and the sound
      noTarget   optional. No ladder and no Marked Targets row, for a message that names no mob (an AOE taunt); its defaults carry neither key (WhoseAlertDefaults in Default-Settings.lua)
      afterSample
                 optional. function(args, order, rowsHidden): a row that is not one of the alert's own outputs (a whisper), drawn below the sample.
                 Orders run from +17; the next section starts at +20, which is why ns.AddWhisperRow steps by fractions

      control    optional, and ONLY on a noTarget section: the builder overwrites it with the Against ladder on any section that has a target, so passing one there is silently lost (Bad Shields puts its health choice here)
]]
function ns.AddWhoseAlertSection(args, prefix, getSettings, order, hidden, options)
	if not options.noTarget then
		options.control = AgainstControl(getSettings)
	end
	local rowsHidden = AddSectionFrame(args, prefix, getSettings, order, hidden, options)

	-- captionRowFirst: Incapacitated's "Long" threshold names the two rows below it, so it leads; Cold Openers' window qualifies the rows above it.
	if options.captionRow and options.captionRowFirst then
		args[prefix .. "CaptionRow"] =
			ns.OptionsSubCaptionRow(order + 6.5, rowsHidden, L[options.captionRow.labelKey], options.captionRow.control)
	end

	-- A section may name its own pair (Incapacitated splits on duration; the game only reports the player's own). The settings key builds the widget key, and ns:Alert is handed the same name.
	local rows = options.rows
		or {
			{ key = "mine", labelKey = options.mineKey, descKey = options.mineDescKey or "ALERT_MINE_DESC" },
			options.othersKey and {
				key = "others",
				labelKey = options.othersKey,
				descKey = options.othersDescKey or "ALERT_OTHERS_DESC",
			} or nil,
		}

	args[prefix .. "WhoseHeaderRow"] = WhoseHeaderRow(order + 6.8, rowsHidden)

	for index, row in ipairs(rows) do
		-- MineRow, OthersRow, ShortRow, LongRow: the stored key, capitalized.
		local widget = prefix .. (row.key:gsub("^%l", string.upper)) .. "Row"
		args[widget] = WhoseRow(order + 6 + index, rowsHidden, getSettings, row.key, row.labelKey, row.descKey)
	end

	if options.captionRow and not options.captionRowFirst then
		args[prefix .. "CaptionRow"] =
			ns.OptionsSubCaptionRow(order + 8.5, rowsHidden, L[options.captionRow.labelKey], options.captionRow.control)
	end

	if not options.noTarget then
		-- Ticked, a raid mark overrides the ladder beside the switch; both are real states, so a plain box rather than a rung.
		args[prefix .. "MarkedRow"] = Kit.SubToggleRow(order + 9, rowsHidden, {
			type = "toggle",
			name = L["ALERT_MARKED_ALWAYS"],
			desc = L["ALERT_MARKED_ALWAYS_DESC"],
			get = function()
				return getSettings().alwaysWhenMarked
			end,
			set = function(_, value)
				getSettings().alwaysWhenMarked = value
				ns.RefreshSettings()
			end,
		})
	end

	-- Extras filter what counts, so they sit with the filters, before the sound. Extras run from +11, sound +14, sample +15, Try It +15.5.
	if options.extraRow then
		options.extraRow(args, order + 11, rowsHidden)
	end

	if not options.noSound then
		AddSoundRow(args, prefix, order + 14, rowsHidden, getSettings)
	end

	AddSample(args, prefix, order + 15, hidden, options.sample, getSettings)

	if options.afterSample then
		options.afterSample(args, order + 17, rowsHidden)
	end
end
