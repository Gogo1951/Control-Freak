local _, ns = ...

-- Bad Mages: the Novas alert. The NOVA category has one member, Frost Nova.

-- mage GUID -> GetTime() of the last alert; one cooldown covers print, sound, announce and whisper.
local lastAlert = {}

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(lastAlert)
end
function ns:HandleNova(
	feature,
	sourceGUID,
	sourceName,
	sourceFlags,
	destGUID,
	destName,
	raidIconIndex,
	spellId,
	spellName,
	ability
)
	local settings = feature.alert

	-- No target filter (noTarget in Options-Bad-Mages.lua: a nova is a ring); the single-target branch is for a nova that doesn't exist yet.
	local targetGUID = not ability.isAoe and destGUID or nil
	local targetIcon = not ability.isAoe and raidIconIndex or nil

	-- Gates before the cooldown: a dropped nova must not whisper or use up the cooldown that would swallow the next real one.
	if not ns:PassesAlertGates(settings, sourceFlags, targetGUID, targetIcon) then
		return
	end

	local now = GetTime()
	local last = lastAlert[sourceGUID]
	local cooldown = ns.ResolveChoice(feature.cooldown, ns.BAD_PET_COOLDOWNS, ns.NOVA_COOLDOWN_DEFAULT)
	if last and now - last < cooldown then
		return
	end
	lastAlert[sourceGUID] = now

	local sourcePart = ns.PlayerPart(sourceName, sourceGUID)
	local spellPart = ns.SpellPart(spellId, spellName)

	if ability.isAoe then
		ns:Alert(settings, "NOVA_AOE", { sourcePart, spellPart }, sourceFlags, nil, nil)
	else
		ns:Alert(
			settings,
			"NOVA",
			{ sourcePart, spellPart, ns.TargetPart(destName, raidIconIndex) },
			sourceFlags,
			destGUID,
			raidIconIndex
		)
	end

	ns.LogWhisperStep("decide (whisper, mage)", feature.whisper, sourceName)

	-- Never whisper yourself; you're reading the print already.
	if feature.whisper and sourceName and not ns.IsMineSource(sourceFlags) then
		ns:QueueGroupWhisper("nova", sourceGUID, sourceName, {
			name = ns.ShortName(sourceName),
			spell = ns.GetSpellDisplay(spellId, spellName, ns.GetSentString("UNKNOWN_SPELL")),
		})
	end
end
