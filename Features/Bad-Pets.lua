local _, ns = ...

local UNIT_TOKENS = ns.UNIT_TOKENS

-- petGUID -> GetTime() of the last alert; one cooldown covers print, sound, announce and whisper.
local lastAlert = {}

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(lastAlert)
end

-- The owner's pet is addressed as "partypetN" / "raidpetN", never "partyNpet".
local function FindPetOwner(petGUID)
	if not petGUID then
		return nil
	end

	if UnitGUID("pet") == petGUID then
		return "player", GetUnitName("player", true), UnitGUID("player")
	end

	if IsInRaid() then
		for i = 1, GetNumGroupMembers() do
			if UnitGUID(UNIT_TOKENS.raidpet[i]) == petGUID then
				local unit = UNIT_TOKENS.raid[i]
				return unit, GetUnitName(unit, true), UnitGUID(unit)
			end
		end
	elseif IsInGroup() then
		for i = 1, 4 do
			if UnitGUID(UNIT_TOKENS.partypet[i]) == petGUID then
				local unit = UNIT_TOKENS.party[i]
				return unit, GetUnitName(unit, true), UnitGUID(unit)
			end
		end
	end

	return nil
end

function ns:HandleBadPets(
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

	-- Gates before the cooldown: a dropped growl must not whisper or use up the cooldown that would swallow the next real one.
	if not ns:PassesAlertGates(settings, sourceFlags, destGUID, raidIconIndex) then
		return
	end

	local now = GetTime()
	local last = lastAlert[sourceGUID]
	local cooldown = ns.ResolveChoice(feature.cooldown, ns.BAD_PET_COOLDOWNS, ns.BAD_PET_COOLDOWN_DEFAULT)
	if last and now - last < cooldown then
		return
	end
	lastAlert[sourceGUID] = now

	local _, ownerName, ownerGUID = FindPetOwner(sourceGUID)
	local isMine = ownerGUID ~= nil and ownerGUID == ns.playerGUID

	-- A pet's guid carries no class, so it takes the color of the class whose ability it cast.
	local petPart = ns.PlayerPart(sourceName, nil, ability.class)
	local spellPart = ns.SpellPart(spellId, spellName)
	local targetPart = ns.TargetPart(destName, raidIconIndex)

	-- The player's own pet names its owner too: the My row can announce, and "your pet" would tell the group the pet is theirs.
	local formatKey, parts
	if ownerName then
		local ownerPart = ns.PlayerPart(ownerName, ownerGUID)
		if ability.isAoe then
			formatKey, parts = "BAD_PET_AOE", { ownerPart, petPart, spellPart }
		else
			formatKey, parts = "BAD_PET", { ownerPart, petPart, spellPart, targetPart }
		end
	else
		if ability.isAoe then
			formatKey, parts = "BAD_PET_UNKNOWN_OWNER_AOE", { petPart, spellPart }
		else
			formatKey, parts = "BAD_PET_UNKNOWN_OWNER", { petPart, spellPart, targetPart }
		end
	end

	-- The row comes from the pet's affiliation bit (MINE for the player's pet). An AOE pet taunt (Suffering) names no mob, so neither target filter applies.
	ns:Alert(settings, formatKey, parts, sourceFlags, destGUID, raidIconIndex)

	ns.LogWhisperStep("decide (whisper, owner, isMine)", feature.whisper, ownerName, isMine)

	-- An AOE taunt hit no single mob, so {target} is the language's words for everything around the pet.
	if feature.whisper and ownerName and not isMine then
		local target
		if ability.isAoe then
			target = ns.GetPetAoeTarget()
		else
			target = destName or ns.GetSentString("UNKNOWN_TARGET")
		end
		ns:QueueGroupWhisper("pet", sourceGUID, ownerName, {
			name = ns.ShortName(ownerName),
			pet = ns.ShortName(sourceName, ns.GetSentString("UNKNOWN_SOURCE")),
			spell = ns.GetSpellDisplay(spellId, spellName, ns.GetSentString("UNKNOWN_SPELL")),
			target = target,
		})
	end
end

--------------------------------------------------------------------------------
-- Pet Check
--------------------------------------------------------------------------------

--[[
    On a dungeon or raid zone-in, one line to the player per pet taunt left on
    auto-cast (PET_TAUNT rows less unticked ones). WoW Forever has no Bad Pets
    tab, so Forever-Casts.lua answers via ns.IsForeverPetCheckOn. A /reload is
    not a zone-in (isReloadingUi). An empty bar at the loading screen's end
    waits for one PET_BAR_UPDATE, then stops listening until the next zone-in.
]]
local function IsPetCheckOn()
	local profile = ns.db and ns.db.profile
	if not profile or not profile.enabled then
		return false
	end
	if ns.FLAVOR == "Camelot" then
		return ns.IsForeverPetCheckOn ~= nil and ns.IsForeverPetCheckOn()
	end
	local feature = profile.badPets
	return feature.enabled and feature.alert.enabled and feature.petCheck == true and ns.IsFeatureGroupOn("badPets")
end

local function InDungeonOrRaid()
	local inInstance, instanceType = IsInInstance()
	return inInstance and (instanceType == "party" or instanceType == "raid")
end

-- WoW Forever can hand back a secret mid-fight; one can't be tested, so it reads as missing.
local function Plain(value)
	if value == nil or (issecretvalue and issecretvalue(value)) then
		return nil
	end
	return value
end

local function PetTauntEntry(spellId, name)
	local entry = spellId and ns.ABILITY_MAP[spellId]
	if entry then
		return entry.category == "PET_TAUNT" and entry or nil
	end
	if not name then
		return nil
	end
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if group.category == "PET_TAUNT" then
			for _, triggerId in ipairs(group.entry.triggers) do
				if ns.GetSpellNameAndIcon(triggerId) == name then
					return group.entry, triggerId
				end
			end
		end
	end
	return nil
end

-- Nil while the bar holds nothing. GetPetActionInfo returns name, texture, isToken, isActive, autoCastAllowed, autoCastEnabled, spellID on all three clients; a token slot (Attack, Follow) is never a taunt.
local function AutoCastTaunts()
	local found, anySlot = {}, false
	for slot = 1, NUM_PET_ACTION_SLOTS or 10 do
		local name, _, isToken, _, _, autoCastEnabled, spellId = GetPetActionInfo(slot)
		name, isToken, autoCastEnabled, spellId = Plain(name), Plain(isToken), Plain(autoCastEnabled), Plain(spellId)
		if type(spellId) ~= "number" then
			spellId = nil
		end
		if name then
			anySlot = true
			if not isToken and autoCastEnabled then
				local entry, nameId = PetTauntEntry(spellId, name)
				if entry and not ns.IsAbilityIgnored(entry) then
					found[#found + 1] = { spellId = spellId or nameId, name = name }
				end
			end
		end
	end
	return anySlot and found or nil
end

local waitingForPetBar = false

local function StopWaiting()
	if waitingForPetBar then
		waitingForPetBar = false
		ns.ListenForPetBar(false)
	end
end

-- Prints the reminders; false while the bar is empty, so the caller can wait for it.
local function RunPetCheck()
	local taunts = AutoCastTaunts()
	if not taunts then
		return false
	end
	local petName = ns.ShortName(Plain(GetUnitName("pet", false)))
	for _, taunt in ipairs(taunts) do
		ns:PrintMessage(string.format(ns.L["PET_CHECK_LINE"], petName, ns.GetSpellDisplay(taunt.spellId, taunt.name)))
	end
	return true
end

function ns:CheckPetOnZoneIn(isReloadingUi)
	StopWaiting()
	if isReloadingUi or not IsPetCheckOn() or not InDungeonOrRaid() then
		return
	end
	if not RunPetCheck() then
		waitingForPetBar = true
		ns.ListenForPetBar(true)
	end
end

function ns:OnPetBarUpdate()
	if not waitingForPetBar then
		return
	end
	StopWaiting()
	if IsPetCheckOn() and InDungeonOrRaid() then
		RunPetCheck()
	end
end
