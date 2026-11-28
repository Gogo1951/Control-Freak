local _, ns = ...

--[[
    Bad Priests: a shield absorbs the damage that gives a rage tank its rage.
    True on Era and TBC only, so the ability is absent from the Wrath folder and
    later and the section can never fire there.

    Gates, cheapest first: class (a rage tank), tanking (ns.FindTankUnit, the
    scope gates' seat test; a cat-form druid isn't tanking), combat (a pre-bubble
    before the pull is harmless, a maintainer decision), health (a shield on
    someone about to die is right, so quiet below the picked line). selfOnly
    narrows all of it to the player.
]]

-- Filed under the player's own affiliation, not the caster's: the section draws one row and every warning goes under it. Combat-Log already required the caster in the group.
local REPORT_AS = COMBATLOG_OBJECT_AFFILIATION_MINE

-- casterGUID -> GetTime() of the last warning; one cooldown covers print, sound, announce and whisper.
local lastWarning = {}

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(lastWarning)
end

local function FindRageTank(settings, destGUID)
	if not destGUID then
		return nil
	end

	if settings.selfOnly and destGUID ~= ns.playerGUID then
		return nil
	end

	local _, class = GetPlayerInfoByGUID(destGUID)
	if not class or not ns.RAGE_TANK_CLASSES[class] then
		return nil
	end

	return ns.FindTankUnit(destGUID)
end

-- The raid mark isn't read: the shield lands on a friendly tank, not what the marked-target override is for.
function ns:HandleBadPriest(
	feature,
	sourceGUID,
	sourceName,
	sourceFlags,
	destGUID,
	destName,
	_raidIconIndex,
	spellId,
	spellName
)
	local settings = feature.alert
	if not settings or not settings.enabled then
		return
	end

	-- Only a hand-cast on one's own character gets here (a priest isn't a rage tank).
	if sourceGUID == destGUID then
		return
	end

	local unit = FindRageTank(settings, destGUID)
	if not unit then
		return
	end

	if not UnitAffectingCombat(unit) then
		return
	end

	local maxHealth = UnitHealthMax(unit)
	if not maxHealth or maxHealth == 0 then
		return
	end

	-- The threshold is a percentage; zero means Always.
	local threshold = ns.ResolveChoice(settings.health, ns.SHIELD_HEALTH_THRESHOLDS, ns.SHIELD_HEALTH_THRESHOLD_DEFAULT)
	if threshold > 0 and (UnitHealth(unit) / maxHealth) * 100 < threshold then
		return
	end

	-- Nothing to classify (noTarget section): nil lets the alert through.
	if not ns:PassesAlertGates(settings, REPORT_AS, nil, nil) then
		return
	end

	local now = GetTime()
	local last = lastWarning[sourceGUID]
	local cooldown = ns.ResolveChoice(settings.cooldown, ns.BAD_PET_COOLDOWNS, ns.SHIELD_COOLDOWN_DEFAULT)
	if last and now - last < cooldown then
		return
	end
	lastWarning[sourceGUID] = now

	local casterPart = ns.PlayerPart(sourceName, sourceGUID)
	local spellPart = ns.SpellPart(spellId, spellName)
	local tankPart = ns.PlayerPart(destName, destGUID)

	ns:Alert(settings, "SHIELD_WARNING", { casterPart, spellPart, tankPart }, REPORT_AS, nil, nil)

	ns.LogWhisperStep("decide (whisper, caster)", settings.whisper, sourceName)

	-- Never whisper yourself; you're reading the print already.
	if settings.whisper and sourceName and not ns.IsMineSource(sourceFlags) then
		ns:QueueGroupWhisper("shield", sourceGUID, sourceName, {
			name = ns.ShortName(sourceName),
			spell = ns.GetSpellDisplay(spellId, spellName, ns.GetSentString("UNKNOWN_SPELL")),
			tank = ns.ShortName(destName, ns.GetSentString("UNKNOWN_SOURCE")),
		})
	end
end
