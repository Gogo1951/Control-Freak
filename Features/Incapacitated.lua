local _, ns = ...

--[[
    Incapacitated: a stunned, feared or silenced tank can't say so, so this puts
    what landed, who cast it, how long, and whether anybody can take it off in
    front of the group. Ported from the reference aura (Loss of Control
    Announcer, wago.io/qhD2-4WN6): the effect list and pick-the-longest rule
    come from it.

    Three sources, as none holds the whole line: C_LossOfControl (classified and
    timed, but names no caster or mob, so no target ladder or raid mark and
    ns:Alert gets nil for both, as Bad Shields does); the player's own debuff by
    spell id (the only place the dispel type lives, the log has no such field);
    and the combat log's mob NAME, stamped as it passes because the debuff's
    sourceUnit token resolves only while the mob is targeted or on a name plate.
]]

-- The player's own loss of control: no flags come with the event, ns.IsGroupSource still reads some, and the handler names the row outright (rowKey).
local MINE_FLAGS = COMBATLOG_OBJECT_AFFILIATION_MINE
	+ COMBATLOG_OBJECT_REACTION_FRIENDLY
	+ COMBATLOG_OBJECT_CONTROL_PLAYER
	+ COMBATLOG_OBJECT_TYPE_PLAYER

-- An older client uses GetNumEvents/GetEventInfo instead; rather than carry both shapes the section goes quiet without the modern pair, and Diagnostics carries a row saying so.
local HAS_LOSS_OF_CONTROL = type(C_LossOfControl) == "table"
	and type(C_LossOfControl.GetActiveLossOfControlDataCount) == "function"
	and type(C_LossOfControl.GetActiveLossOfControlData) == "function"

-- Only so an unexpected client can't spin the loop forever; it stops at the first empty slot anyway.
local MAX_DEBUFF_SCAN = 64

-- GetTime() of the last line sent. ns.INCAPACITATED_COOLDOWN in Data/Data.lua says why it's a constant, not a setting.
local lastAlert = 0

local lastAnnounced = {}

-- One slot, as in Interrupts.lua: both events describe the same instant. The spell id and window stop it answering for a different debuff.
local lastAura = {}

ns.stateResets[#ns.stateResets + 1] = function()
	lastAlert = 0
	wipe(lastAnnounced)
	wipe(lastAura)
end

-- Stamped by Combat-Log for debuffs landing on the player and interrupts aimed at them. Buffs never reach here: a HoT overwriting the slot would cost the fear beside it its caster.
function ns.RememberIncapacitatingAura(spellId, sourceName)
	if not spellId or not sourceName then
		return
	end
	lastAura.spellId, lastAura.sourceName, lastAura.at = spellId, sourceName, GetTime()
end

local function RecallAuraSource(spellId)
	if not spellId or lastAura.spellId ~= spellId then
		return nil
	end
	if GetTime() - lastAura.at > ns.INCAPACITATED_AURA_WINDOW then
		return nil
	end
	return lastAura.sourceName
end

--[[
    Matched on the spell id C_LossOfControl handed over, so no name comparison.
    Trap: LossOfControlData carries spellID and AuraData spellId; the wrong one
    compares nil to a number forever.
]]
local function FindPlayerDebuff(spellId)
	if not spellId then
		return nil
	end
	-- Retail engine: in-combat aura reads come back secret, so the line drops its dispel type there rather than throw.
	if C_Secrets and C_Secrets.ShouldAurasBeSecret() then
		return nil
	end
	for index = 1, MAX_DEBUFF_SCAN do
		local aura = C_UnitAuras.GetDebuffDataByIndex("player", index)
		if not aura then
			return nil
		end
		if aura.spellId == spellId then
			return aura
		end
	end
	return nil
end

-- A locType mapped to two boxes passes when either is ticked (reasoning beside ns.INCAPACITATED_EFFECTS). An unmapped one stays quiet rather than announce under a name nobody chose.
local function IsWanted(settings, locType)
	local keys = locType and ns.INCAPACITATED_EFFECTS[locType]
	if not keys then
		return false
	end
	local effects = settings.effects
	if not effects then
		return false
	end
	for _, key in ipairs(keys) do
		if effects[key] then
			return true
		end
	end
	return false
end

--[[
    The worst effect, the reference aura's rule: stunned 2s and feared 6s is a
    tank gone for six, and announcing the stun would promise a taunt that isn't
    coming. No time remaining means indefinite (Mind Control), so it outranks
    every timed one. The active list is re-read, not taken from the payload, so
    one path covers a fresh application and a second landing on top.
]]
local function WorstActive(settings)
	local count = C_LossOfControl.GetActiveLossOfControlDataCount()
	local worst, worstRemaining

	for index = 1, count do
		local data = C_LossOfControl.GetActiveLossOfControlData(index)
		if data and IsWanted(settings, data.locType) then
			local remaining = data.timeRemaining
			if not remaining then
				return data
			end
			if not worstRemaining or remaining > worstRemaining then
				worst, worstRemaining = data, remaining
			end
		end
	end

	return worst
end

-- LOSS_OF_CONTROL_ADDED carries an event index on some flavors and nothing on others, so the payload is ignored.
function ns:OnLossOfControlAdded()
	if not HAS_LOSS_OF_CONTROL then
		return
	end

	local profile = ns.db and ns.db.profile
	if not profile or not profile.enabled then
		return
	end

	local feature = profile.incapacitated
	local settings = feature and feature.alert
	if not settings or not settings.enabled then
		return
	end

	-- Asked here, not by Alert-Gates' registration test: that decides whether the COMBAT LOG is hooked, and this trigger isn't on that path.
	if not ns:IsFeatureGateOpen(feature) then
		return
	end

	local data = WorstActive(settings)
	if not data then
		return
	end
	if data.startTime and data.spellID == lastAnnounced.spellID and data.startTime == lastAnnounced.startTime then
		return
	end

	-- duration, not timeRemaining (the same number at the event's start). No duration runs until somebody breaks it and counts as LONG.
	local duration = data.duration
	local timed = duration ~= nil and duration > 0

	-- Which row this line answers to; not a filter. ns.INCAPACITATED_LONG_THRESHOLDS says why the ladder starts at one.
	local threshold =
		ns.ResolveChoice(settings.longThreshold, ns.INCAPACITATED_LONG_THRESHOLDS, ns.INCAPACITATED_LONG_DEFAULT)
	local rowKey = (not timed or duration >= threshold) and "long" or "short"

	-- Asked here too, before the cooldown: an effect whose row goes nowhere must not use up the window that would swallow the next one.
	local doPrint, channel = ns.ResolveAlertDestination(settings, MINE_FLAGS, rowKey)
	if not doPrint and not channel then
		return
	end

	local now = GetTime()
	if now - lastAlert < ns.INCAPACITATED_COOLDOWN then
		return
	end
	lastAlert = now
	lastAnnounced.spellID, lastAnnounced.startTime = data.spellID, data.startTime

	local spellId = data.spellID
	local aura = FindPlayerDebuff(spellId)
	-- Combat log first: its name needs no unit to resolve; the debuff's sourceUnit token is only a fallback.
	local sourcePart = RecallAuraSource(spellId)
		or (aura and aura.sourceUnit and GetUnitName(aura.sourceUnit, true))
		or ns.LocalePart("UNKNOWN_CASTER")

	-- No dispel type drops the clause rather than printing empty brackets, so it picks the format; with timed/indefinite that makes four.
	local dispelKey = aura and ns.DISPEL_TYPES[aura.dispelName or ""]

	-- Tank, then Healer, then the class name (the ALWAYS rung lets that through). Tank wins when both: Main Tank is a deliberate assignment, a role tag can be left over from a dungeon.
	local seat
	if ns.IsPlayerTank() then
		seat = ns.LocalePart("INCAPACITATED_ROLE_TANK")
	elseif ns.IsPlayerHealer() then
		seat = ns.LocalePart("INCAPACITATED_ROLE_HEALER")
	else
		seat = ns.ClassName(select(2, UnitClass("player")), UnitSex("player"))
	end

	local parts = { seat }
	if timed then
		-- Rounded UP: a fear reported as 5.9 promises a taunt back sooner than it's coming.
		local seconds = math.ceil(duration)
		parts[#parts + 1] = ns.LocalePart(seconds == 1 and "INCAPACITATED_SECOND" or "INCAPACITATED_SECONDS", seconds)
	end
	parts[#parts + 1] = ns.PlayerPart(GetUnitName("player", true), ns.playerGUID)
	parts[#parts + 1] = ns.SpellPart(spellId, aura and aura.name)
	if dispelKey then
		parts[#parts + 1] = ns.LocalePart("DISPEL_" .. dispelKey)
	end
	parts[#parts + 1] = sourcePart

	local formatKey = "INCAPACITATED"
	if not dispelKey then
		formatKey = formatKey .. "_PLAIN"
	end
	if not timed then
		formatKey = formatKey .. "_INDEFINITE"
	end

	ns:Alert(settings, formatKey, parts, MINE_FLAGS, nil, nil, rowKey)
end
