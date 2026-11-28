local _, ns = ...

local bit_band = bit.band

-- Alias of the live table: ns.BuildAbilityIndex wipes it, never replaces it.
local ABILITY_MAP = ns.ABILITY_MAP

--------------------------------------------------------------------------------
-- Combat Outcomes
--------------------------------------------------------------------------------

local SWING_SUBEVENTS = {
	SWING_DAMAGE = true,
	SWING_MISSED = true,
}

-- REFRESH is absent: at the top stack it fires on every reapplication, none a new stack.
local ARMOR_SUBEVENTS = {
	SPELL_AURA_APPLIED = true,
	SPELL_AURA_APPLIED_DOSE = true,
	SPELL_AURA_REMOVED = true,
}

--[[
    Cold Openers and Bad Parry Monkeys share this dispatch but disagree about
    auto-attacks on purpose: a cold opener is about abilities (auto-attacks are
    dodged constantly and would bury the specials), while a melee DPS's parries
    come mostly from auto-attacks, the ones worth catching.
]]
local function DispatchMiss(
	sourceGUID,
	sourceName,
	sourceFlags,
	destGUID,
	destName,
	raidIconIndex,
	spellId,
	spellName,
	missType,
	isSwing
)
	-- Section switches first: the gates below ask the group's tank state, and every miss in the zone reaches here.
	local profile = ns.db.profile
	local tankingTools = profile.tankingTools
	local parryMonkeys = profile.badParryMonkeys
	local coldOpener = not isSwing and tankingTools.coldOpener.enabled
	local parry = missType == "PARRY" and (parryMonkeys.alert.enabled or parryMonkeys.monkey.enabled)
	if not coldOpener and not parry then
		return
	end

	if not ns.IsGroupSource(sourceFlags) then
		return
	end

	if coldOpener and ns:IsFeatureGateOpen(tankingTools) then
		ns:HandleColdOpener(
			tankingTools,
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			raidIconIndex,
			spellId,
			spellName,
			missType
		)
	end

	if parry and ns:IsFeatureGateOpen(parryMonkeys) then
		ns:HandleBadParryMonkey(
			parryMonkeys,
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			raidIconIndex,
			missType
		)
	end
end

--------------------------------------------------------------------------------
-- Raid Icons
--------------------------------------------------------------------------------

local RAID_ICON_INDEX = {
	[COMBATLOG_OBJECT_RAIDTARGET1] = 1,
	[COMBATLOG_OBJECT_RAIDTARGET2] = 2,
	[COMBATLOG_OBJECT_RAIDTARGET3] = 3,
	[COMBATLOG_OBJECT_RAIDTARGET4] = 4,
	[COMBATLOG_OBJECT_RAIDTARGET5] = 5,
	[COMBATLOG_OBJECT_RAIDTARGET6] = 6,
	[COMBATLOG_OBJECT_RAIDTARGET7] = 7,
	[COMBATLOG_OBJECT_RAIDTARGET8] = 8,
}

local function GetRaidIconIndex(destRaidFlags)
	if not destRaidFlags then
		return nil
	end
	return RAID_ICON_INDEX[bit_band(destRaidFlags, COMBATLOG_OBJECT_RAIDTARGET_MASK)]
end

--------------------------------------------------------------------------------
-- COMBAT_LOG_EVENT_UNFILTERED
--------------------------------------------------------------------------------

--[[
    Dedupe key: timestamp + caster + spell + outcome (one AoE taunt lands an
    aura per mob), plus the mob for a Single Target taunt (Righteous Defense
    takes up to three, each to be named). Outcome stays in the key: a time-window
    throttle would merge a cast with its miss and swallow every resist.
]]
local lastTimestamp, lastSourceGUID, lastSpellId, lastOutcome, lastDestGUID

function ns:OnCombatLogEventUnfiltered()
	local timestamp, subevent, _, sourceGUID, sourceName, sourceFlags, _, destGUID, destName, destFlags, destRaidFlags, spellId, spellName, _, extra, extraName =
		CombatLogGetCurrentEventInfo()

	-- Returns 15 and 16 are the interrupted spell's id and name (the miss type for SPELL_MISSED). Take the name too: Era reports id 0 for some interrupts.
	--[[
	    C_LossOfControl carries no caster, and the debuff's sourceUnit token
	    resolves only while the mob is targeted or on a name plate, so the cast is
	    stamped here and read back when LOSS_OF_CONTROL_ADDED fires. Interrupts
	    count too: a lockout like Shield Bash is a SPELL_INTERRUPT, never an aura.
	    Ahead of the interrupt branch, which drops a mob's interrupt on its source
	    gate. Behind the feature's switches and a guid test: auras land on the
	    player several times a second, and a HoT overwriting the slot would cost
	    the fear beside it its caster.
	]]
	if
		destGUID == ns.playerGUID
		and (subevent == "SPELL_INTERRUPT" or (subevent == "SPELL_AURA_APPLIED" and extra == "DEBUFF"))
	then
		local incapacitatedProfile = ns.db.profile.incapacitated
		if incapacitatedProfile.enabled and incapacitatedProfile.alert.enabled then
			ns.RememberIncapacitatingAura(spellId, sourceName)
		end
	end

	if subevent == "SPELL_INTERRUPT" then
		-- Mobs interrupt too, and this branch returns before the ability path's source gate, so it needs its own.
		if not ns.IsGroupSource(sourceFlags) then
			return
		end
		if not ns:IsFeatureGateOpen(ns.db.profile.interrupts) then
			return
		end
		-- Written by hand: the raw combat log is excluded from the log, and these slots are what an interrupt report reads.
		if ns.diagnostics and ns.diagnostics.logging and ns.LogEventNow then
			ns:LogEventNow("COMBAT_LOG_EVENT_UNFILTERED", subevent, sourceName, destName, spellId, extra, extraName)
		end
		ns:HandleInterrupt(
			timestamp,
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			GetRaidIconIndex(destRaidFlags),
			spellId,
			spellName,
			extra,
			extraName
		)
		return
	end

	-- Ahead of the ability lookup, because a swing carries no tracked spell id.
	if SWING_SUBEVENTS[subevent] then
		ns.RememberEnemyTarget(sourceGUID, destGUID)
	end

	-- Only Cold Opener reads the pull clock, so nothing else pays to keep it.
	local tankingToolsProfile = ns.db.profile.tankingTools
	if tankingToolsProfile.enabled and tankingToolsProfile.coldOpener.enabled then
		ns.RememberEnemyFirstSeen(sourceGUID)
		ns.RememberEnemyFirstSeen(destGUID)
	end

	--[[
	    Tank Deaths carries no tracked ability, so it's handled before the lookup.
	    UNIT_DIED is the only event reporting a death as it happens (UNIT_HEALTH
	    is late and not for every unit); it names no source, so the dead player's
	    flags travel with it.
	]]
	if subevent == "UNIT_DIED" then
		ns:HandleUnitDeath(destGUID, destName, destFlags)
	end

	--[[
	    Cold Opener, Armor Debuffs and Parry read raw outcomes, so they run BEFORE
	    the ability lookup, which drops every id the add-on doesn't own. The miss
	    type moves: SWING_MISSED's twelfth return (landing in spellId),
	    SPELL_MISSED's fifteenth. The wrong slot compares a number to "PARRY"
	    forever.
	]]
	if subevent == "SWING_MISSED" or subevent == "SPELL_MISSED" then
		local isSwing = subevent == "SWING_MISSED"
		DispatchMiss(
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			GetRaidIconIndex(destRaidFlags),
			isSwing and 0 or spellId,
			not isSwing and spellName or nil,
			isSwing and spellId or extra,
			isSwing
		)
	elseif ARMOR_SUBEVENTS[subevent] then
		-- Switch and spell id first, both table reads: auras land several times a second and almost none are ours.
		local tankingTools = ns.db.profile.tankingTools
		if
			tankingTools.armor.enabled
			and ns.IsArmorDebuffSpell(spellId)
			and ns.IsGroupSource(sourceFlags)
			and ns:IsFeatureGateOpen(tankingTools)
		then
			ns:HandleArmorDebuffs(
				tankingTools,
				subevent,
				sourceFlags,
				destGUID,
				destName,
				GetRaidIconIndex(destRaidFlags),
				spellId
			)
		end
	end

	if SWING_SUBEVENTS[subevent] then
		return
	end

	local ability = ABILITY_MAP[spellId]
	if not ability then
		return
	end
	if ns.IsAbilityIgnored(ability) then
		return
	end
	if not ns.IsGroupSource(sourceFlags) then
		return
	end

	local category = ability.category
	if category == "PET_TAUNT" and not ns.IsPetSource(sourceFlags) then
		return
	end

	local feature = ns.db.profile[ns.CATEGORY_FEATURE[category]]
	if not ns:IsFeatureGateOpen(feature, category == "TAUNT" and ns.IsAoeTaunt(ability)) then
		return
	end

	local outcome
	if ability.detection == "AURA" then
		if subevent == "SPELL_AURA_APPLIED" or subevent == "SPELL_AURA_REFRESH" then
			outcome = "SUCCESS"
		end
	elseif subevent == "SPELL_CAST_SUCCESS" then
		outcome = "SUCCESS"
	end

	-- An AoE taunt fires one miss per immune mob: noise. Single or AoE is the player's pick, not the data's.
	if not outcome and subevent == "SPELL_MISSED" and category == "TAUNT" and not ns.IsAoeTaunt(ability) then
		outcome = "FAIL"
	end

	if not outcome then
		return
	end

	-- A refresh is not a new shield: a healer keeping one rolling would repeat the reported mistake.
	if category == "SHIELD" and subevent ~= "SPELL_AURA_APPLIED" then
		return
	end

	local dedupeDestGUID = (category == "TAUNT" and not ns.IsAoeTaunt(ability)) and destGUID or nil
	if
		timestamp == lastTimestamp
		and sourceGUID == lastSourceGUID
		and spellId == lastSpellId
		and outcome == lastOutcome
		and dedupeDestGUID == lastDestGUID
	then
		return
	end
	lastTimestamp, lastSourceGUID, lastSpellId, lastOutcome, lastDestGUID =
		timestamp, sourceGUID, spellId, outcome, dedupeDestGUID

	local raidIconIndex = GetRaidIconIndex(destRaidFlags)

	if ns.diagnostics and ns.diagnostics.logging and ns.LogEventNow then
		ns:LogEventNow("COMBAT_LOG_EVENT_UNFILTERED", subevent, sourceName, destName, spellId, outcome)
	end

	if category == "TAUNT" then
		ns:HandleTaunt(
			feature,
			outcome,
			extra,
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
	elseif category == "FEAR" then
		ns:HandleFear(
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
	elseif category == "NOVA" then
		ns:HandleNova(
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
	elseif category == "SHIELD" then
		ns:HandleBadPriest(
			feature,
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			raidIconIndex,
			spellId,
			spellName
		)
	elseif category == "PET_TAUNT" then
		ns:HandleBadPets(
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
	elseif category == "COOLDOWN" then
		ns:HandlePeerPressure(
			feature,
			sourceGUID,
			sourceName,
			sourceFlags,
			destGUID,
			destName,
			spellId,
			spellName,
			ability
		)
	end
end
