local _, ns = ...

--------------------------------------------------------------------------------
-- Alert Gate
--------------------------------------------------------------------------------

--[[
    The seat questions (roleScope, groupHasTank) are checked in
    ns:IsFeatureGateOpen but deliberately NOT in the registration test: the raid
    Main Tank assignment fires no reliable event, so a registration keyed on it
    could leave the combat log unhooked with nothing to correct it. Zone does
    fire, so it can gate registration.
]]

-- Anything but a stored false is on, so a profile saved before the groups existed fires as it did.
function ns.IsFeatureGroupOn(featureKey)
	local group = ns.FEATURE_GROUP_OF[featureKey]
	if not group then
		return true
	end
	local groups = ns.db.profile.featureGroups
	return not groups or groups[group.key] ~= false
end

-- The gates hold the feature's table, not its key, so the key is found by identity.
local function FeatureGroupIsOn(feature)
	local profile = ns.db.profile
	for featureKey in pairs(ns.FEATURE_GROUP_OF) do
		if profile[featureKey] == feature then
			return ns.IsFeatureGroupOn(featureKey)
		end
	end
	return true
end

local function FeatureCouldFire(feature)
	if not feature or not feature.enabled then
		return false
	end
	if not FeatureGroupIsOn(feature) then
		return false
	end
	if feature.instanceOnly then
		local inInstance, instanceType = IsInInstance()
		if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then
			return false
		end
	end
	return true
end

--[[
    A nil roleScope means "not asked", the contract ns.FEATURE_SCOPE_OPTIONS is
    built on; don't fold it into ResolveChoice's default, or it can't be told
    from a stored rung.
    TANK_HEALER is an OR: nobody tanks and heals at once, so an AND would mean
    "never". ResolveChoice sends a retired rung to ALWAYS, not to silence.
]]
local function PassesRoleFilter(feature)
	if not feature.roleScope then
		return true
	end
	local scope = ns.ResolveChoice(feature.roleScope, ns.ROLE_SCOPES, ns.ROLE_SCOPE_DEFAULT)
	if scope == "ALWAYS" then
		return true
	end
	if scope ~= "HEALER" and ns.IsPlayerTank() then
		return true
	end
	if scope ~= "TANK" and ns.IsPlayerHealer() then
		return true
	end
	return false
end

-- skipTankCheck (AOE taunts) is the maintainer's decision: the press that matters comes as the tank dies.
function ns:IsFeatureGateOpen(feature, skipTankCheck)
	if not FeatureCouldFire(feature) then
		return false
	end
	if not PassesRoleFilter(feature) then
		return false
	end
	if not skipTankCheck and feature.groupHasTank and not ns.GroupHasTank() then
		return false
	end
	return true
end

function ns:IsAlertGateOpen()
	local profile = ns.db and ns.db.profile
	if not profile or not profile.enabled then
		return false
	end
	for _, key in ipairs(ns.FEATURE_KEYS) do
		if FeatureCouldFire(profile[key]) then
			return true
		end
	end
	return false
end
