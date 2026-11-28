local _, ns = ...

-- No steal detection: a planned taunt swap and a stolen mob are the same combat-log lines (README-Technical.md, Taunts).

-- A failed taunt prints only its failure line, since success is the taunt's aura landing.
local MISS_FORMATS = {
	MISS = "TAUNT_MISSED",
	RESIST = "TAUNT_RESISTED",
	IMMUNE = "TAUNT_IMMUNE",
}

function ns:HandleTaunt(
	feature,
	outcome,
	missType,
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
	local sourcePart = ns.PlayerPart(sourceName, sourceGUID)
	local spellPart = ns.SpellPart(spellId, spellName)
	local targetPart = ns.TargetPart(destName, raidIconIndex)

	if outcome == "FAIL" then
		local formatKey = MISS_FORMATS[missType] or "TAUNT_FAILED"
		-- The immune line leads with the MOB (the immunity is what happened), so its parts run mob, taunter, taunt.
		if formatKey == "TAUNT_IMMUNE" then
			ns:Alert(
				feature.failed,
				formatKey,
				{ targetPart, sourcePart, spellPart },
				sourceFlags,
				destGUID,
				raidIconIndex
			)
		else
			ns:Alert(
				feature.failed,
				formatKey,
				{ sourcePart, spellPart, targetPart },
				sourceFlags,
				destGUID,
				raidIconIndex
			)
		end
		return
	end

	-- An AOE taunt reports the cast, not a mob: the section draws no target filter, and the first destGUID would be one of many.
	if ns.IsAoeTaunt(ability) then
		ns:Alert(feature.aoe, "TAUNT_AOE", { sourcePart, spellPart }, sourceFlags, nil, nil)
		return
	end

	--[[
	    A taunt on a mob already hitting the taunter is a threat refresh, not a
	    save. Only a positive match is suppressed, so a mob whose target we never
	    saw still announces. Recorded either way: the mob is theirs now.
	]]
	local alreadyTheirs = ns.EnemyWasAlreadyOn(destGUID, sourceGUID)
	ns.RememberEnemyTarget(destGUID, sourceGUID)

	if not alreadyTheirs then
		ns:Alert(
			feature.success,
			"TAUNT_SUCCESS",
			{ sourcePart, spellPart, targetPart },
			sourceFlags,
			destGUID,
			raidIconIndex
		)
	end
end
