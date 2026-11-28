local _, ns = ...

local UNIT_TOKENS = ns.UNIT_TOKENS

--[[
    Armor Debuffs: timed from the first component to land, reported once the set
    is complete. The set is five Sunders OR Expose Armor, plus Faerie Fire and
    Curse of Recklessness if asked, but those are only waited on when the group
    has a druid or warlock, or the line would never print.
    Stacks are counted here, not read from the dose field: it sits in a
    different return slot per sub-event, and a count restarted by every fresh
    SPELL_AURA_APPLIED can't be silently wrong.
]]

local DEBUFF_BY_ID = {}
for _, debuff in ipairs(ns.ARMOR_DEBUFFS) do
	for _, spellId in ipairs(debuff.ids) do
		DEBUFF_BY_ID[spellId] = debuff
	end
end

-- Read by the combat-log dispatch: an aura on anybody is dropped on a table lookup, not a group scan.
function ns.IsArmorDebuffSpell(spellId)
	return DEBUFF_BY_ID[spellId] ~= nil
end

-- destGUID -> { started, counts, reported }. Bounded, not pruned, like the other per-mob caches.
local runs = {}
local runCount = 0
local RUN_LIMIT = 200

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(runs)
	runCount = 0
end

local function Forget(destGUID)
	if runs[destGUID] then
		runs[destGUID] = nil
		runCount = runCount - 1
	end
end

--[[
    Deliberately NOT filtered on alive or connected, unlike ns.GroupHasTank: this
    asks "could this debuff ever land" (a dead druid is still the reason to wait
    for Faerie Fire). Answered once per frame per class: every stack asks, and
    the roster can't change within one timestamp.
]]
local groupClassFrame
local groupClassAnswers = {}

local function WalkGroupForClass(class)
	if select(2, UnitClass("player")) == class then
		return true
	end

	local tokens, count
	if IsInRaid() then
		tokens, count = UNIT_TOKENS.raid, GetNumGroupMembers()
	elseif IsInGroup() then
		tokens, count = UNIT_TOKENS.party, 4
	else
		return false
	end

	for index = 1, count do
		local unit = tokens[index]
		if UnitExists(unit) and select(2, UnitClass(unit)) == class then
			return true
		end
	end

	return false
end

function ns.GroupHasClass(class)
	local now = GetTime()
	if groupClassFrame ~= now then
		groupClassFrame = now
		wipe(groupClassAnswers)
	end
	local answer = groupClassAnswers[class]
	if answer == nil then
		answer = WalkGroupForClass(class)
		groupClassAnswers[class] = answer
	end
	return answer
end

-- The armor half is an OR (Sunder or Expose); each extra is an AND, only when asked for AND somebody in the group could cast it.
local function IsComplete(counts, settings)
	local armor = false

	for _, debuff in ipairs(ns.ARMOR_DEBUFFS) do
		local up = (counts[debuff.key] or 0) >= debuff.stacks
		if debuff.satisfies == "ARMOR" then
			armor = armor or up
		elseif settings[debuff.setting] and ns.GroupHasClass(debuff.requiresClass) then
			if not up then
				return false
			end
		end
	end

	return armor
end

--[[
    A fresh APPLIED restarts that component's count, so a re-sundered target
    times from its own first stack. The caster's flags aren't read: the report
    files under the player's own affiliation.
]]
function ns:HandleArmorDebuffs(feature, subevent, _sourceFlags, destGUID, destName, raidIconIndex, spellId)
	local debuff = DEBUFF_BY_ID[spellId]
	if not debuff or not destGUID then
		return
	end

	-- Only the ARMOR component ending ends the run: Faerie Fire dropping is one reapplication away, Sunder or Expose dropping means starting over.
	if subevent == "SPELL_AURA_REMOVED" then
		if debuff.satisfies == "ARMOR" then
			Forget(destGUID)
		end
		return
	end

	local run = runs[destGUID]
	if not run then
		if runCount >= RUN_LIMIT then
			wipe(runs)
			runCount = 0
		end
		runCount = runCount + 1
		run = { started = GetTime(), counts = {}, reported = false }
		runs[destGUID] = run
	end

	if subevent == "SPELL_AURA_APPLIED" then
		run.counts[debuff.key] = 1
	else
		run.counts[debuff.key] = (run.counts[debuff.key] or 0) + 1
	end

	if run.reported then
		return
	end

	local settings = feature.armor
	if not settings or not IsComplete(run.counts, settings) then
		return
	end
	run.reported = true

	-- One decimal: a stack-up is measured in globals.
	local elapsed = string.format("%.1f", GetTime() - run.started)

	-- The player's own affiliation, not the caster's, which would pick a row by who happened to finish.
	ns:Alert(settings, "ARMOR_REPORT", {
		ns.TargetPart(destName, raidIconIndex),
		elapsed,
	}, COMBATLOG_OBJECT_AFFILIATION_MINE, destGUID, raidIconIndex)
end
