local _, ns = ...

--[[
    WoW Forever only: the Camelot TOC loads this in place of Combat-Log, Taunts
    and Interrupts. The combat log is forbidden there, so everything comes from
    the player's and pet's own cast events, the only casts handed over in plain
    values: nobody else's taunt or interrupt is visible, nor whether a taunt
    landed. Any value can come back secret mid-fight and a secret can't be
    compared, so every one is checked first and treated as missing.
]]

--------------------------------------------------------------------------------
-- Secret Values
--------------------------------------------------------------------------------

local function IsSecret(value)
	return issecretvalue ~= nil and issecretvalue(value)
end

local function Readable(value)
	if value == nil or IsSecret(value) then
		return nil
	end
	return value
end

local function ReadableName(value)
	value = Readable(value)
	if value == "" then
		return nil
	end
	return value
end

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

local function ForeverSection(featureKey, sectionKey)
	local profile = ns.db and ns.db.profile
	if not profile or not profile.enabled then
		return nil
	end
	local feature = profile.forever[featureKey]
	if not feature.enabled then
		return nil
	end
	local section = feature[sectionKey]
	if not section.enabled then
		return nil
	end
	return section
end

-- Bad-Pets.lua runs the pet check itself, the same on both games; this only answers whether the page has it on. It follows the My Pet's Taunts row too (issue #30): a row neither printing nor announcing turns the reminder off.
function ns.IsForeverPetCheckOn()
	local section = ForeverSection("taunts", "taunt")
	if not section or ns.db.profile.forever.taunts.petCheck ~= true then
		return false
	end
	local row = section.pet
	if not row then
		return false
	end
	return row.print == true or ns.ResolveChoice(row.announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT) ~= "NEVER"
end

--------------------------------------------------------------------------------
-- Parts
--------------------------------------------------------------------------------

local function PlayerSource()
	local _, class = UnitClass("player")
	return ns.PlayerPart(GetUnitName("player", false), ns.playerGUID, class)
end

-- In a dungeon the mark may come back hidden; the line then goes without it.
local MARK_UNITS = { "target", "focus", "mouseover" }

local function FindMark(name)
	for _, unit in ipairs(MARK_UNITS) do
		if ReadableName(GetUnitName(unit, false)) == name then
			return Readable(GetRaidTargetIndex(unit))
		end
	end
	return nil
end

-- A hidden name can't go into chat: the no-name format goes to the player alone (ns:DeliverAlert).
local function DeliverAboutMob(settings, formatKey, noNameKey, parts, rowKey, name, hidden, mark)
	if name then
		parts[#parts + 1] = ns.TargetPart(name, mark)
		ns:DeliverAlert(settings, formatKey, parts, rowKey)
	else
		ns:DeliverAlert(settings, noNameKey, parts, rowKey, hidden)
	end
end

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

-- UNIT_SPELLCAST_SENT is the one event naming the player's target, just before the success; one slot is enough as a taunt is instant.
local sentCast = {}

function ns:OnUnitSpellcastSent(unit, targetName, castGUID)
	if unit ~= "player" then
		return
	end
	sentCast.guid = Readable(castGUID)
	sentCast.hidden = IsSecret(targetName)
	sentCast.name = ReadableName(targetName)
end

local function HandlePlayerTaunt(entry, castGUID, spellId)
	local isAoe = ns.IsAoeTaunt(entry)
	local settings = ForeverSection("taunts", isAoe and "aoe" or "taunt")
	if not settings then
		return
	end
	local parts = { PlayerSource(), ns.SpellPart(spellId) }

	if isAoe then
		ns:DeliverAlert(settings, "TAUNT_AOE", parts, "mine")
		return
	end

	local name, hidden
	if castGUID and sentCast.guid == castGUID then
		name, hidden = sentCast.name, sentCast.hidden
	end
	DeliverAboutMob(
		settings,
		"TAUNT_SUCCESS",
		"FOREVER_TAUNT_NO_TARGET",
		parts,
		"mine",
		name,
		hidden,
		name and FindMark(name)
	)
end

local function HandlePetTaunt(entry, spellId)
	local settings = ForeverSection("taunts", "taunt")
	if not settings then
		return
	end
	local parts = { ns.PlayerPart(GetUnitName("pet", false), UnitGUID("pet"), entry.class), ns.SpellPart(spellId) }
	local rawName = GetUnitName("pettarget", false)
	local name = ReadableName(rawName)
	DeliverAboutMob(
		settings,
		"TAUNT_SUCCESS",
		"FOREVER_TAUNT_NO_TARGET",
		parts,
		"pet",
		name,
		IsSecret(rawName),
		name and Readable(GetRaidTargetIndex("pettarget"))
	)
end

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

--[[
    The game hides which enemy cast stopped and who stopped it, but GetTime is
    the same for every event in one frame, so an interrupt counts when an
    enemy's cast stops in its frame. The miss: an interrupt that hits nothing in
    the frame a teammate's lands takes the credit. Both halves clear on a match,
    so one stop seen through the target and a nameplate reports once.
]]
local kick = {}
local stop = {}

local function IsLogging()
	return ns.diagnostics and ns.diagnostics.logging and ns.LogEventNow
end

-- Steps go to the diagnostics log so a "my kick wasn't announced" report answers itself. Callers pass raw values and a constant label, never a built string: off has to mean off.
local function LogInterruptStep(step, ...)
	if IsLogging() then
		ns:LogEventNow("FOREVER_INTERRUPT", step, ...)
	end
end

-- A kick whose frame has passed can never match again (GetTime only grows), so its miss is logged once, when the next kick or enemy stop shows the frame is over.
local function LogMissedKick(now)
	if not IsLogging() or not kick.at or kick.at == now or kick.missLogged then
		return
	end
	kick.missLogged = true
	LogInterruptStep("not counted, no enemy cast stopped in the kick's frame (spellId, kickAt)", kick.spellId, kick.at)
end

local function TryInterruptMatch()
	if not kick.at or kick.at ~= stop.at then
		return
	end
	local spellId, name, hidden, mark = kick.spellId, stop.name, stop.hidden, stop.mark
	wipe(kick)
	wipe(stop)

	local settings = ForeverSection("interrupts", "alert")
	if not settings then
		LogInterruptStep("matched, but the Interrupts alert is off (spellId)", spellId)
		return
	end
	LogInterruptStep("matched (spellId, name, hidden, mark)", spellId, name, hidden, mark)
	local parts = { PlayerSource(), ns.SpellPart(spellId) }
	DeliverAboutMob(settings, "FOREVER_INTERRUPT", "FOREVER_INTERRUPT_NO_TARGET", parts, "mine", name, hidden, mark)
end

-- The group's own units, whose stopped casts are never an interrupt of the player's.
local function IsGroupUnit(unit)
	return unit == "player" or unit == "pet" or unit:find("^party") ~= nil or unit:find("^raid") ~= nil
end

-- The log drops these events raw (Diagnostics/Event-Log.lua), so every stop outside the group is written back here, the ignored ones with why.
local function OnEnemyCastStopped(event, unit, ...)
	if type(unit) ~= "string" or IsGroupUnit(unit) then
		return
	end
	if IsLogging() then
		ns:LogEventNow(event, unit, ...)
	end
	if UnitCanAttack("player", unit) == false then
		LogInterruptStep("stop ignored, not an enemy (unit)", unit)
		return
	end
	local now = GetTime()
	LogMissedKick(now)
	local rawName = GetUnitName(unit, false)
	local name = ReadableName(rawName)
	-- The same stop seen through a second unit only fills in what the first could not read.
	if stop.at == now and stop.name then
		LogInterruptStep("stop ignored, already read through another unit (unit)", unit)
		return
	end
	stop.at = now
	stop.name = name
	stop.hidden = IsSecret(rawName)
	stop.mark = name and Readable(GetRaidTargetIndex(unit))
	TryInterruptMatch()
end

function ns:OnUnitSpellcastInterrupted(...)
	OnEnemyCastStopped("UNIT_SPELLCAST_INTERRUPTED", ...)
end

function ns:OnUnitSpellcastChannelStop(...)
	OnEnemyCastStopped("UNIT_SPELLCAST_CHANNEL_STOP", ...)
end

--------------------------------------------------------------------------------
-- UNIT_SPELLCAST_SUCCEEDED
--------------------------------------------------------------------------------

function ns:OnUnitSpellcastSucceeded(unit, castGUID, spellId)
	spellId = Readable(spellId)
	if not spellId then
		return
	end
	local entry = ns.ABILITY_MAP[spellId]

	if unit == "pet" then
		if entry and entry.category == "PET_TAUNT" then
			HandlePetTaunt(entry, spellId)
		end
		return
	end

	if unit ~= "player" then
		return
	end
	if entry and entry.category == "TAUNT" then
		HandlePlayerTaunt(entry, Readable(castGUID), spellId)
	end
	if ns.INTERRUPT_SPELLS[spellId] then
		local now = GetTime()
		LogMissedKick(now)
		wipe(kick)
		kick.at = now
		kick.spellId = spellId
		LogInterruptStep("kick (spellId, kickAt)", spellId, now)
		TryInterruptMatch()
	end
end

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(sentCast)
	wipe(kick)
	wipe(stop)
end
