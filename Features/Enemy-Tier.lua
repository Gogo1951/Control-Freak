local _, ns = ...

local UNIT_TOKENS = ns.UNIT_TOKENS

--------------------------------------------------------------------------------
-- Enemy Lookups
--------------------------------------------------------------------------------

--[[
    The log names a mob by guid only, so find a unit token pointing at it. Own
    target leads (a single-target taunt needs one), then fight frames, name
    plates, and last the group's targets: the taunter's target IS the mob, for a
    taunt across the room. focus and boss1-5 don't exist on every client;
    UnitGUID answers nil for an absent token, so no capability probe.
]]
local ENEMY_UNIT_CANDIDATES = {
	"target",
	"focus",
	"mouseover",
	"boss1",
	"boss2",
	"boss3",
	"boss4",
	"boss5",
}

local function FindEnemyUnit(guid)
	for _, unit in ipairs(ENEMY_UNIT_CANDIDATES) do
		if UnitGUID(unit) == guid then
			return unit
		end
	end

	if C_NamePlate and C_NamePlate.GetNamePlates then
		for _, plate in ipairs(C_NamePlate.GetNamePlates()) do
			local unit = plate.namePlateUnitToken
			if unit and UnitGUID(unit) == guid then
				return unit
			end
		end
	end

	local tokens, count
	if IsInRaid() then
		tokens, count = UNIT_TOKENS.raidTarget, GetNumGroupMembers()
	elseif IsInGroup() then
		tokens, count = UNIT_TOKENS.partyTarget, 4
	else
		return nil
	end

	for index = 1, count do
		local unit = tokens[index]
		if UnitGUID(unit) == guid then
			return unit
		end
	end

	return nil
end

--[[
    A mob's rung on the Against ladder (ns.TARGET_RUNGS in Data/Data.lua), read
    from classification and level: BOSS is worldboss or level -1 ("??"); ELITE_0
    is elite/rareelite at or above the player's level; ELITE below it; ALL else.
    ELITE_0 is where a dungeon boss lives: it has no skull, so level is the only
    tell (a 60 clearing a 60 dungeon meets trash at 58, bosses at 61-63).

    nil means the question couldn't be asked (no unit token, or a player's guid
    because the ability landed on a group member) and ns:Alert passes it:
    failing closed would swallow the boss taunt the filter was turned on for.

    Cached per guid, emptied whole when full. A level-up mid-session leaves
    ELITE_0 stale until the next loading screen.
]]
-- Rung name -> position in the ladder, so a comparison is one table read.
ns.TARGET_TIER = {}
for index, rung in ipairs(ns.TARGET_RUNGS) do
	ns.TARGET_TIER[rung] = index
end

local ELITE_CLASSIFICATIONS = { elite = true, rareelite = true }
local TIER = ns.TARGET_TIER
local TIER_CACHE_LIMIT = 500

local tierByGUID = {}
local tierCacheCount = 0

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(tierByGUID)
	tierCacheCount = 0
end

local function ClassifyUnit(unit)
	local classification = UnitClassification(unit)
	local level = UnitLevel(unit)

	if classification == "worldboss" or level == -1 then
		return TIER.BOSS
	end

	if ELITE_CLASSIFICATIONS[classification] then
		if level >= UnitLevel("player") then
			return TIER.ELITE_0
		end
		return TIER.ELITE
	end

	return TIER.ALL
end

function ns.GetEnemyTier(guid)
	if not guid then
		return nil
	end

	-- An ability cast on a group member (Righteous Defense) hands us a player, not the mob: unanswerable, so ns:Alert lets it through.
	if ns.IsPlayerGUID(guid) then
		return nil
	end

	local cached = tierByGUID[guid]
	if cached ~= nil then
		return cached
	end

	local unit = FindEnemyUnit(guid)
	if not unit then
		return nil
	end

	local tier = ClassifyUnit(unit)

	if tierCacheCount >= TIER_CACHE_LIMIT then
		wipe(tierByGUID)
		tierCacheCount = 0
	end
	tierByGUID[guid] = tier
	tierCacheCount = tierCacheCount + 1

	return tier
end
