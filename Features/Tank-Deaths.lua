local _, ns = ...

--[[
    Tank Deaths: the tank death is the alert (it changes what everyone does
    next, and raid frames are worst at showing it), plus a LOG beside it: nine
    class rows with no sounds (nine sounds on a wipe is a drum solo). The alert
    goes through ns:Alert; the log through ns:PrintLine, a personal watch list.
]]

local HAS_FEIGN_DEATH = type(UnitIsFeignDeath) == "function"

-- GetTime() of the last line per class, so a wipe reads as a handful of lines. ns.DEATH_CLASS_COOLDOWN says why it's a constant.
local lastClassAlert = {}

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(lastClassAlert)
end

-- In a raid ns.IsUnitTank means the Main Tank assignment alone: a healer with a leftover Tank tag would be reported as "Tank Down!" (Utilities.lua says why the tag counts only in a party).
local function IsTank(unit)
	return unit and ns.IsUnitTank(unit) or false
end

--[[
    UNIT_DIED, from Combat-Log. A non-player GUID is dropped on a string test
    before the group walk (mobs and pets are most of what it carries). The walk
    proves the player was in the group and yields the unit token the seat test
    needs. destFlags are the dead player's: ns:Alert reads them where it would
    read a caster's.
]]
function ns:HandleUnitDeath(destGUID, destName, destFlags)
	if not ns.IsPlayerGUID(destGUID) then
		return
	end

	local profile = ns.db and ns.db.profile
	if not profile or not profile.enabled then
		return
	end

	local feature = profile.tankDeaths
	if not feature or not feature.enabled then
		return
	end

	local unit = ns.FindGroupUnit(destGUID)
	if not unit then
		return
	end

	-- Feign Death reaches the combat log as UNIT_DIED.
	if HAS_FEIGN_DEATH and UnitIsFeignDeath(unit) then
		return
	end

	-- Asked here, not by Alert-Gates' registration test, as Incapacitated does: this runs off a sub-event nothing else has gated.
	if not ns:IsFeatureGateOpen(feature) then
		return
	end

	local _, class, _, _, sex = GetPlayerInfoByGUID(destGUID)
	local playerPart = ns.PlayerPart(destName, destGUID, class)
	local isMine = destGUID == ns.playerGUID

	--[[
	    The seat beats the class and only one line is sent ("Tank Down!" says all
	    the Warrior line would). The destination is asked here because a tank
	    death the section won't report falls through to the log: someone who
	    switched Others' off and ticked Warrior still wants warriors.
	]]
	local settings = feature.alert
	local rowKey = isMine and "mine" or "others"
	local doPrint, channel = ns.ResolveAlertDestination(settings, destFlags, rowKey)
	if IsTank(unit) and settings.enabled and (doPrint or channel) then
		ns:Alert(settings, "TANK_DEATHS_TANK_LINE", { playerPart }, destFlags, nil, nil, rowKey)
		return
	end

	-- Your own death never reaches the log (you're looking at a release button); it reaches only the My row above, and only while tanking.
	if isMine then
		return
	end

	if not class or not feature.classes[class] then
		return
	end

	local now = GetTime()
	local last = lastClassAlert[class]
	if last and now - last < ns.DEATH_CLASS_COOLDOWN then
		return
	end
	lastClassAlert[class] = now

	-- The class leads and is spelled out, not left to the name's color: a color isn't a label (and color-blind players need it).
	ns:PrintLine("TANK_DEATHS_CLASS_LINE", { ns.ClassName(class, sex), playerPart })
end
