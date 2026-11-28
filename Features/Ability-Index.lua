local _, ns = ...

--------------------------------------------------------------------------------
-- Ability Lookup
--------------------------------------------------------------------------------

--[[
    Absence from the flavor folder is the only defense against Blizzard reusing
    an id for a different ability: the id still resolves, so no existence check
    can tell. A trigger this client doesn't know is inert, so other flavors'
    ranks cost nothing.
    A row is drawn only with a known trigger; name and icon come from the highest
    one, so a renamed ability (Turn Undead, Turn Evil) shows this client's name.
]]
local ABILITY_MAP = {}
local ABILITY_GROUPS = {}

-- Peer Pressure's rows live in Data/{Game}/Peer-Pressure-Abilities-{Game}.lua, same row shape.
local ABILITY_LISTS = { "ABILITIES", "PEER_PRESSURE_ABILITIES" }

local function IndexEntry(entry)
	local group = {
		entry = entry,
		class = entry.class,
		category = entry.category,
	}

	for _, spellId in ipairs(entry.triggers) do
		ABILITY_MAP[spellId] = entry
		local name, icon = ns.GetSpellNameAndIcon(spellId)
		if name then
			group.maxRankId = spellId
			group.name, group.icon = name, icon
		end
	end

	if group.maxRankId then
		ABILITY_GROUPS[#ABILITY_GROUPS + 1] = group
	end
end

-- Core calls this on PLAYER_LOGIN, before the options panels that draw its rows.
function ns.BuildAbilityIndex()
	wipe(ABILITY_MAP)
	wipe(ABILITY_GROUPS)

	for _, listName in ipairs(ABILITY_LISTS) do
		for _, entry in ipairs(ns[listName]) do
			IndexEntry(entry)
		end
	end
end

-- Wiped, never replaced: Combat-Log aliases the table at load.
ns.ABILITY_MAP = ABILITY_MAP
ns.ABILITY_GROUPS = ABILITY_GROUPS

--[[
    Ignored if any trigger is: the one rule the checkbox and combat log share.
    Per-id would disagree once a row gains a trigger the old profile never saw.
    A shipsOff row starts unticked; ticking stores false so the profile stays a
    diff against the data, and an untick still beats a tick.
]]
function ns.IsAbilityIgnored(entry)
	local ignored = ns.db.profile.ignoredSpells
	local ticked = false
	for _, spellId in ipairs(entry.triggers) do
		local value = ignored[spellId]
		if value then
			return true
		end
		if value == false then
			ticked = true
		end
	end
	return entry.shipsOff == true and not ticked
end

function ns.SetAbilityTracked(entry, tracked)
	local ignored = ns.db.profile.ignoredSpells
	for _, spellId in ipairs(entry.triggers) do
		if not tracked then
			ignored[spellId] = true
		elseif entry.shipsOff then
			ignored[spellId] = false
		else
			ignored[spellId] = nil
		end
	end
end

--------------------------------------------------------------------------------
-- Taunt Kind
--------------------------------------------------------------------------------

ns.TAUNT_KINDS = { "SINGLE", "AOE" }

-- isAoe in Data/{Game}/Abilities-{Game}.lua sets the kind; only kindChoice (Righteous Defense) reads the player's pick.
function ns.IsTauntKindLocked(entry)
	return not entry.kindChoice
end

function ns.GetTauntKind(entry)
	if not ns.IsTauntKindLocked(entry) then
		local kind = ns.db.profile.tauntKinds[entry.triggers[1]]
		if kind == "SINGLE" or kind == "AOE" then
			return kind
		end
	end
	return entry.isAoe and "AOE" or "SINGLE"
end

function ns.IsAoeTaunt(entry)
	return ns.GetTauntKind(entry) == "AOE"
end

--------------------------------------------------------------------------------
-- Category to Feature
--------------------------------------------------------------------------------

ns.CATEGORY_FEATURE = {
	TAUNT = "taunts",
	FEAR = "fears",
	PET_TAUNT = "badPets",
	SHIELD = "badPriests",
	NOVA = "badMages",
	COOLDOWN = "peerPressure",
}
