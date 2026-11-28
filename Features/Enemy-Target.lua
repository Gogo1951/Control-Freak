local _, ns = ...

--------------------------------------------------------------------------------
-- Who Each Enemy Is Already On
--------------------------------------------------------------------------------

--[[
    By the time a taunt's aura lands the mob has already changed target, so a
    unit-token read answers with the taunter. The combat log is the only strictly
    earlier source, and melee swings are the honest signal (a spell can land
    anywhere).
    Unknown means report, FOR TAUNTS: they only suppress on a positive match.
    The parry warning reads the cache the other way (ns.EnemyIsOnSomeoneElse,
    quiet on unknown): read a consumer's own file before assuming which way an
    unknown answers.
]]
local ENEMY_TARGET_LIMIT = 500

-- Filled by the swing dispatch in Features/Combat-Log.lua, and by ns:HandleTaunt through ns.RememberEnemyTarget.
local enemyTarget = {}
local enemyTargetCount = 0

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(enemyTarget)
	enemyTargetCount = 0
end

function ns.RememberEnemyTarget(enemyGUID, playerGUID)
	if not enemyGUID or not playerGUID then
		return
	end
	if not ns.IsPlayerGUID(playerGUID) or ns.IsPlayerGUID(enemyGUID) then
		return
	end
	if enemyTarget[enemyGUID] == nil then
		-- Emptied whole when full, not pruned: the loss is only a line that would have been suppressed.
		if enemyTargetCount >= ENEMY_TARGET_LIMIT then
			wipe(enemyTarget)
			enemyTargetCount = 0
		end
		enemyTargetCount = enemyTargetCount + 1
	end
	enemyTarget[enemyGUID] = playerGUID
end

function ns.EnemyWasAlreadyOn(enemyGUID, playerGUID)
	return enemyGUID ~= nil and enemyTarget[enemyGUID] == playerGUID
end

-- A mob nobody was seen swinging at answers false: "not on somebody else" covers "not settled yet".
function ns.EnemyIsOnSomeoneElse(enemyGUID, playerGUID)
	if not enemyGUID then
		return false
	end
	local holder = enemyTarget[enemyGUID]
	return holder ~= nil and holder ~= playerGUID
end
