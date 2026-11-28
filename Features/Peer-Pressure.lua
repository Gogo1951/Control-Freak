local _, ns = ...

--[[
    Another player of YOUR class pressed a tracked cooldown, so you can press
    yours. Combat-Log has already matched a ticked row, checked the group, opened
    the scope gates and deduped. Rows are class-locked, so the row's class
    against your own is the whole test.
]]
local playerClass

function ns:HandlePeerPressure(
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
	playerClass = playerClass or select(2, UnitClass("player"))
	if ability.class ~= playerClass then
		return
	end

	-- A group member's pet carries the group's flags too, and no pet casts a class cooldown worth hearing.
	if not ns.IsPlayerGUID(sourceGUID) then
		return
	end

	local formatKey = "PEER_PRESSURE"
	local parts = { ns.PlayerPart(sourceName, sourceGUID), ns.SpellPart(spellId, spellName) }
	if destName and destGUID ~= sourceGUID and ns.IsPlayerGUID(destGUID) then
		formatKey = "PEER_PRESSURE_TARGET"
		parts[3] = ns.PlayerPart(destName, destGUID)
	end

	-- The section names no mob, so no guid or mark go to the gates; the affiliation bit picks the My or Others' row.
	ns:Alert(feature.alert, formatKey, parts, sourceFlags)
end
