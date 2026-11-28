local _, ns = ...

-- [spellId] = true, -- Ability Name (Rank)
ns.INTERRUPT_SPELLS = {
	-- DRUID
	[16979] = true, -- Feral Charge (Bear)
	[1238122] = true, -- Feral Charge

	-- MAGE
	[2139] = true, -- Counterspell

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
	2026-11-27, wago.tools, WoW Forever 1.60.1.71139

Notes
	- The player's own interrupts, every rank. WoW Forever keeps the combat log from add-ons, so Features/Forever-Casts.lua reads these off the player's own successful casts and pairs each with an enemy cast stopping at the same moment.
	- Feral Charge has two ids on this client: 16979, named Feral Charge (Bear), and 1238122, a WoW Forever variant the druid trains. Both charge and interrupt through the same effect, so both are listed.
	- Skull Bash (410176) and Rebuke (425609) are in this client's tables but are Season of Discovery runes, so they are left out.
	- Pets are left out on purpose: the Forever interrupt line counts the player's casts only, so the Felhunter's Spell Lock (19244, 19647) is not here.
	- Every flavor folder declares this table, but only Features/Forever-Casts.lua reads it, and only the Camelot TOC loads that file. Every other flavor reads interrupts off the combat log, which needs no list.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/classic/spell=1766/kick
	https://www.wowhead.com/classic/spell=6552/pummel
	https://www.wowhead.com/classic/spell=72/shield-bash
	https://www.wowhead.com/classic/spell=8042/earth-shock
	https://www.wowhead.com/classic/spell=2139/counterspell
	https://www.wowhead.com/classic/spell=15487/silence
	https://www.wowhead.com/classic/spell=16979/feral-charge

wago.tools
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71139

QuestieDB
	None.
]]
