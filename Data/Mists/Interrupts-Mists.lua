local _, ns = ...

-- [spellId] = true, -- Ability Name (Rank)
ns.INTERRUPT_SPELLS = {}

--[[
How We Got the Data

Last Validated
	Never.

Notes
	- The player's own interrupts, every rank: the spells WoW Forever's Features/Forever-Casts.lua reads off the player's own successful casts.
	- Only Features/Forever-Casts.lua reads this table, and only the Camelot TOC loads that file, so on this client it is declared empty for the shape every folder shares.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	None.

QuestieDB
	None.
]]
