local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- [spellId] = true, -- Ability Name (Rank)
ns.INTERRUPT_SPELLS = {
	-- DRUID
	[16979] = true, -- Feral Charge
	[410176] = true, -- Skull Bash

	-- MAGE
	[2139] = true, -- Counterspell

	-- PALADIN
	[425609] = true, -- Rebuke

	-- PRIEST
	[15487] = true, -- Silence

	-- ROGUE
	[1766] = true, -- Kick (Rank 1)
	[1767] = true, -- Kick (Rank 2)
	[1768] = true, -- Kick (Rank 3)
	[1769] = true, -- Kick (Rank 4)

	-- SHAMAN
	[8042] = true, -- Earth Shock (Rank 1)
	[8044] = true, -- Earth Shock (Rank 2)
	[8045] = true, -- Earth Shock (Rank 3)
	[8046] = true, -- Earth Shock (Rank 4)
	[10412] = true, -- Earth Shock (Rank 5)
	[10413] = true, -- Earth Shock (Rank 6)
	[10414] = true, -- Earth Shock (Rank 7)

	-- WARRIOR
	[72] = true, -- Shield Bash (Rank 1)
	[1671] = true, -- Shield Bash (Rank 2)
	[1672] = true, -- Shield Bash (Rank 3)
	[6552] = true, -- Pummel (Rank 1)
	[6554] = true, -- Pummel (Rank 2)
}

--[[
How We Got the Data

Last Validated
	2026-11-27, wago.tools, Season of Discovery 1.15.9.70576

Notes
	- The player's own interrupts, every rank: the spells WoW Forever's Features/Forever-Casts.lua reads off the player's own successful casts.
	- Only Features/Forever-Casts.lua reads this table, and only the Camelot TOC loads that file, so on this client it is declared for the shape every folder shares.
	- The rows are every interrupt this client trains, found by the interrupt effect, plus the priest's Silence, less the Felhunter's Spell Lock (19244, 19647), which is a pet's cast. Skull Bash and Rebuke are the druid's and the paladin's rune interrupts.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=1.15.9.70576
	https://wago.tools/db2/SpellEffect?build=1.15.9.70576
	https://wago.tools/db2/SkillLineAbility?build=1.15.9.70576

QuestieDB
	None.
]]
