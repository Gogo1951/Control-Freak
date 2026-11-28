local _, ns = ...

-- [itemId] = { kind, via, on, spell }, -- Item Name
ns.ITEMS = {
	-- Taunts
	[4366] = { kind = "TAUNT", via = "CREATURE", on = "USE", spell = 4071 }, -- Target Dummy
	[4392] = { kind = "TAUNT", via = "CREATURE", on = "USE", spell = 4072 }, -- Advanced Target Dummy
	[16023] = { kind = "TAUNT", via = "CREATURE", on = "USE", spell = 19805 }, -- Masterwork Target Dummy

	-- Fears
	[4852] = { kind = "FEAR", via = "SPELL", on = "USE", spell = 5134 }, -- Flash Bomb

	-- Armor
	[869] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 13752 }, -- Dazzling Longsword
	[1434] = { kind = "ARMOR", via = "SPELL", on = "USE", spell = 13424 }, -- Glowing Wax Stick
	[6909] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 1292657 }, -- Strike of the Hydra
	[7344] = { kind = "ARMOR", via = "SPELL", on = "USE", spell = 9176 }, -- Torch of Holy Flame
	[7961] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 9806 }, -- Phantom Blade
	[9465] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 1293005 }, -- Digmaster 5000
	[9485] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 1293005 }, -- Vibroblade
	[11607] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 15280 }, -- Dark Iron Sunderer
	[11635] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 13526 }, -- Hookfang Shanker
	[12798] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 16928 }, -- Annihilator
	[13204] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 17315 }, -- Bashguuder
	[13286] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 17315 }, -- Rivenspike
	[17766] = { kind = "ARMOR", via = "SPELL", on = "HIT", spell = 21961 }, -- Princess Theradras' Scepter

	-- Crowd Control
	[835] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 8312 }, -- Large Rope Net
	[942] = { kind = "CONTROL", via = "SPELL", on = "EQUIP", spell = 18799 }, -- Freezing Band
	[1404] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 835 }, -- Tidal Charm
	[2091] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1090 }, -- Magic Dust
	[3078] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1292647 }, -- Naga Heartpiercer
	[3434] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 700 }, -- Slumber Sand
	[4360] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4064 }, -- Rough Copper Bomb
	[4370] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4065 }, -- Large Copper Bomb
	[4374] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4066 }, -- Small Bronze Bomb
	[4380] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4067 }, -- Big Bronze Bomb
	[4390] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4068 }, -- Iron Grenade
	[4394] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4069 }, -- Big Iron Bomb
	[4403] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 4067 }, -- Portable Bronze Mortar
	[4941] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 8312 }, -- Really Sticky Glue
	[7375] = { kind = "CONTROL", via = "SPELL", on = "EQUIP", spell = 9160 }, -- Green Whelp Armor
	[7506] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 8344 }, -- Gnomish Universal Remote
	[7710] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1293482 }, -- Loksey's Training Stick
	[7734] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 14537 }, -- Six Demon Bag
	[7736] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1293654 }, -- Fight Club
	[9394] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 22641 }, -- Horned Viking Helmet
	[9477] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1294339 }, -- The Chief's Enforcer
	[10514] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 12421 }, -- Mithril Frag Bomb
	[10562] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 12543 }, -- Hi-Explosive Bomb
	[10577] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 13237 }, -- Goblin Mortar
	[10586] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 12562 }, -- The Big One
	[10588] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 22641 }, -- Goblin Rocket Helmet
	[10627] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1300209 }, -- Bludgeon of the Grinning Dog
	[10720] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 13120 }, -- Gnomish Net-o-Matic Projector
	[10726] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 13180 }, -- Gnomish Mind Control Cap
	[10830] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 13808 }, -- M73 Frag Grenade
	[11608] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 15283 }, -- Dark Iron Pulverizer
	[11625] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1300754 }, -- Enthralled Sphere
	[11905] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 15712 }, -- Linken's Boomerang
	[12528] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 56 }, -- The Judge's Gavel
	[12796] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 56 }, -- Hammer of the Titans
	[13198] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 17308 }, -- Hurd Smasher
	[13393] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 17500 }, -- Malown's Slam
	[13515] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1299443 }, -- Ramstein's Lightning Bolts
	[13953] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1293654 }, -- Silent Fang
	[15993] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 19769 }, -- Thorium Grenade
	[16005] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 19784 }, -- Dark Iron Bomb
	[16040] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 19821 }, -- Arcane Bomb
	[17073] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 21152 }, -- Earthshaker
	[19323] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 23454 }, -- The Unstoppable Force
	[21134] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 26108 }, -- Dark Edge of Insanity
	[22198] = { kind = "CONTROL", via = "SPELL", on = "EQUIP", spell = 27561 }, -- Jagged Obsidian Shield
	[260793] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269161 }, -- SAF-T Copper Bomb
	[260795] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269192 }, -- EZ-Thro Copper Bomb XL
	[260797] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269216 }, -- SAF-T Bronze Bomb
	[260802] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269268 }, -- EZ-Thro Bronze Mortar
	[260805] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269272 }, -- SAF-T Bomb
	[260809] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269278 }, -- Tru-Trigger Frag Bomb
	[260816] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269330 }, -- EZ-Thro Thorium Grenade
	[260817] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269334 }, -- EZ-Thro Dark Bomb
	[260818] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1269337 }, -- EZ-Thro Mana Bomb
	[274152] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1293306 }, -- Roogug's Severed Head
	[275009] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1315972 }, -- Emblem of Slamming
	[277132] = { kind = "CONTROL", via = "SPELL", on = "USE", spell = 1301683 }, -- Harvester Override Signalcaster
	[285281] = { kind = "CONTROL", via = "SPELL", on = "HIT", spell = 1318178 }, -- Arcanite Blacksmith Hammer

	-- Group Buffs
	[10030] = { kind = "BUFF", via = "SPELL", on = "USE", spell = 12022 }, -- Admiral's Hat
	[13937] = { kind = "BUFF", via = "SPELL", on = "USE", spell = 18264 }, -- Headmaster's Charge
	[18606] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 23034 }, -- Alliance Battle Standard
	[18607] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 23035 }, -- Horde Battle Standard
	[19045] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 23539 }, -- Stormpike Battle Standard
	[19046] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 23538 }, -- Frostwolf Battle Standard
	[20503] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 24854 }, -- Enamored Water Spirit
	[279938] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307397 }, -- Trapper's Workbench
	[279940] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307396 }, -- Toxin Study
	[279943] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307393 }, -- Spinning Wheel
	[279944] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307392 }, -- Sharpening Wheel
	[279947] = { kind = "BUFF", via = "CREATURE", on = "USE", spell = 1307387 }, -- Seed Hybridizer
	[279948] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307386 }, -- Rock Garden
	[279951] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307265 }, -- Plague Doctor's Laboratory
	[279952] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307264 }, -- Molten Foundry
	[279955] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307261 }, -- Master Forge
	[279956] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307259 }, -- Mana Well
	[279957] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307257 }, -- Cookie's Feast
	[279959] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307255 }, -- Loom
	[279960] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307254 }, -- Lodestone
	[279962] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307251 }, -- Incense Candle
	[279964] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307248 }, -- Greenhouse
	[279965] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307247 }, -- Fishing Rack
	[279966] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307246 }, -- Fishing Hut
	[279967] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307245 }, -- Fish Bowl
	[279968] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307244 }, -- First Aid Kit
	[279969] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307243 }, -- Field Guide
	[279970] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307242 }, -- Fermenter
	[279972] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307240 }, -- Faction Banner
	[279973] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307239 }, -- Faction Banner
	[279976] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307234 }, -- Enchanted Lute
	[279979] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307229 }, -- Camp Chair
	[279985] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307223 }, -- Arcane Salvager
	[279987] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307176 }, -- Arcane Forge
	[279988] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307175 }, -- Anvil
	[279990] = { kind = "BUFF", via = "OBJECT", on = "USE", spell = 1307172 }, -- Alchemy Laboratory

	-- Resurrection
	[5232] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 20707 }, -- Minor Soulstone
	[7148] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 8342 }, -- Goblin Jumper Cables
	[8546] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 10850 }, -- Powerful Smelling Salts
	[16892] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 20762 }, -- Lesser Soulstone
	[16893] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 20763 }, -- Soulstone
	[16895] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 20764 }, -- Greater Soulstone
	[16896] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 20765 }, -- Major Soulstone
	[18587] = { kind = "RESURRECT", via = "SPELL", on = "USE", spell = 22999 }, -- Goblin Jumper Cables XL

	-- Summons
	[3456] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 9515 }, -- Dog Whistle
	[4384] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 4074 }, -- Explosive Sheep
	[4395] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 4100 }, -- Goblin Land Mine
	[4396] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 4073 }, -- Mechanical Dragonling
	[5052] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 5161 }, -- Unconscious Dig Rat
	[5332] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 6084 }, -- Glowing Cat Figurine
	[10576] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 23075 }, -- Mithril Mechanical Dragonling
	[10587] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 23134 }, -- Goblin Bomb Dispenser
	[10719] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 4074 }, -- Mobile Alarm
	[10725] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 23133 }, -- Gnomish Battle Chicken
	[10847] = { kind = "SUMMON", via = "CREATURE", on = "HIT", spell = 13049 }, -- Dragon's Call
	[12592] = { kind = "SUMMON", via = "CREATURE", on = "HIT", spell = 16602 }, -- Blackblade of Shahram
	[13353] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 17490 }, -- Book of the Dead
	[13382] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 6251 }, -- Cannonball Runner
	[14022] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 18307 }, -- Barov Peasant Caller
	[14023] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 18308 }, -- Barov Peasant Caller
	[16022] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 19804 }, -- Arcanite Dragonling
	[17067] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 17490 }, -- Ancient Cornerstone Grimoire
	[18082] = { kind = "SUMMON", via = "CREATURE", on = "EQUIP", spell = 1294255 }, -- Zum'rah's Vexing Cane
	[18297] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 22792 }, -- Thornling Seed
	[18645] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 23004 }, -- Gnomish Alarm-O-Bot
	[21326] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 26066 }, -- Defender of the Timbermaw
	[21579] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 26391 }, -- Vanquished Tentacle of C'Thun
	[22332] = { kind = "SUMMON", via = "CREATURE", on = "EQUIP", spell = 1302108 }, -- Blade of Necromancy
	[23379] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 29305 }, -- Cinder Bracers
	[260800] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 1269265 }, -- Shafety Sheep
	[268873] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 1294063 }, -- Defender of the Barkskin
	[274761] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 1295272 }, -- Parachute-Priest Pager
	[276744] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 1315190 }, -- Zarla's Snack Pouch
	[282720] = { kind = "SUMMON", via = "CREATURE", on = "USE", spell = 1314364 }, -- Spider Swarm

	-- Portals
	[22589] = { kind = "PORTAL", via = "OBJECT", on = "USE", spell = 28148 }, -- Atiesh, Greatstaff of the Guardian
	[22630] = { kind = "PORTAL", via = "OBJECT", on = "USE", spell = 28148 }, -- Atiesh, Greatstaff of the Guardian
	[22631] = { kind = "PORTAL", via = "OBJECT", on = "USE", spell = 28148 }, -- Atiesh, Greatstaff of the Guardian
	[22632] = { kind = "PORTAL", via = "OBJECT", on = "USE", spell = 28148 }, -- Atiesh, Greatstaff of the Guardian

	-- Services
	[18232] = { kind = "SERVICE", via = "CREATURE", on = "USE", spell = 22700 }, -- Field Repair Bot 74A
	[260807] = { kind = "SERVICE", via = "CREATURE", on = "USE", spell = 1318024 }, -- Compact Critter Carrier
	[279941] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307395 }, -- Tanning Rack
	[279945] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307391 }, -- Sewing Machine
	[279949] = { kind = "SERVICE", via = "CREATURE", on = "USE", spell = 1307385 }, -- Repair Bot
	[279950] = { kind = "SERVICE", via = "CREATURE", on = "USE", spell = 1307266 }, -- Reagent Bot
	[279961] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307252 }, -- Journeyman Campfire Kit
	[279974] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307237 }, -- Expert Campfire Kit
	[279978] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307230 }, -- Camp Tent
	[279981] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307227 }, -- Basic Campfire Kit
	[279982] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307226 }, -- Iron Oven
	[279989] = { kind = "SERVICE", via = "OBJECT", on = "USE", spell = 1307174 }, -- Anarchist's Workbench
}

--[[
How We Got the Data

Last Validated
	2026-11-27, wago.tools, WoW Forever 1.60.1.71139

Notes
	- Every item a player can get that acts on someone besides its user, so the Data Review can search for more items like these from the item side, not only through the spells in Abilities. No feature reads this table yet. Validate Data exports it, and its DATA_TRACKED column marks the rows whose spell an Abilities row listens for.
	- What counts: an item that taunts, fears, lowers armor or crowd-controls an enemy; buffs the whole group; resurrects another player; puts a creature in the fight; opens a portal; or puts a service in the world, such as a repair bot, a mailbox or a resistance cauldron.
	- kind is that job: TAUNT, FEAR, ARMOR, CONTROL, BUFF, RESURRECT, SUMMON, PORTAL or SERVICE. An item that does several takes the first in that order, except that battle standards and Enamored Water Spirit's totem are BUFF.
	- via is how the effect reaches its targets. SPELL means the item's own spell does it. CREATURE means it summons something that does: a target dummy taunts, the Battle Chicken fights. OBJECT means it places something in the world, like Atiesh's portal or a campfire.
	- on is when the spell fires: USE, EQUIP, or HIT for a weapon's chance on hit. An equip or hit effect counts only when it acts on an enemy, or calls a creature into the fight.
	- spell is the item's spell: for a USE row the one the combat log reports when the item is used, and for an EQUIP or HIT row the equip spell that carries the effect. Validate Data's SPELL_ID column reads only the Use spell, so it should match a USE row and is blank on most EQUIP and HIT rows.
	- WoW Forever gave some items new spells. Its armor-lowering, silencing and stunning procs carry new ids (Strike of the Hydra, Digmaster 5000, Vibroblade, Silent Fang, The Chief's Enforcer, Bludgeon of the Grinning Dog), and the Mechanical and Arcanite Dragonlings' Use is now their summon (4073, 19804), with the spell they carried on Classic Era moved to an equip effect.
	- Found two ways. From the spell side, every item's spell is followed through its triggered spells, looking for taunts, threat, fear, armor reduction, crowd control, party-wide auras, resurrection, summons and placed objects. From the item side, every item whose Use is a scripted dummy the tables can't follow is read by its description and sorted by hand. That is how the Gnomish gadgets, the Six Demon Bag and the Goblin Bomb Dispenser got in, and the dragonlings and the Battle Chicken too where their summon is scripted. On this client both searches also ran over every item WoW Forever added or gave a new spell: its own engineering bombs, weapons and trinkets that now stun or charm one kind of creature, and its camp features.
	- Camp features are WoW Forever's craftable campfires and the things placed beside them. Each one lets others sitting nearby use it or gain its bonus, so they count. A feature that grants a bonus, or all the benefits of one that does, is BUFF; the campfires, bots, crafting stations and Camp Tent are SERVICE.
	- Left out: quest items, spell books, recipes and blueprints, companion pets and mounts, fireworks, toys and holiday items, brews, single-target scrolls and bandages (they help one player, not the group), test and placeholder items, and Gnomish Shrink Ray (a debuff with no kind here). Also left out: Abyss Shard, a free cast of the warlock's own Summon Voidwalker, and Mechanical Yeti, the reward toy from its Winterspring quest chain.
	- Left out on this client too: the threat trinkets and weapons, Transformative Cocoon and Mysticbloom Seed (they act only on their user); the familiar scrolls, Steam Tonk Controller, Replica Ironforge Air Rifle, Traveler's Symbols and the Tradeskill Signposts (toys); and Baron's Scepter and the other equip effects that help the party without acting on an enemy.
	- Obtainable means QuestieDB lists a drop, vendor or quest reward, or a recipe creates it. QuestieDB lists no source for world drops and raid-boss drops, so Dazzling Longsword, Freezing Band, Tidal Charm, Princess Theradras' Scepter, Earthshaker, Ancient Cornerstone Grimoire, Dark Edge of Insanity and Dragon's Call stay as known drops. Stormwind Medallion, Hunting Net and Spiked Collar have no source anywhere and are left out as likely unobtainable.
	- WoW Forever's own items are checked in QuestieDB's Forever corrections and against the recipes this client trains. With no source there and no recipe, these are left out as likely unobtainable: Scented Runewood Brooch, Worgenbane Talisman, Lichbane, Sayaad Charm, Theka's Last Breath, Foxtail Ward, Thaelemaches' Talisman, Wolf Whistle, Brittle Trap, Portable Repair Bot, Portable Wormhole Generator, Shen'dorei Windwell, Adventurer's Tent, Scroll of Endless Fortitude, Scroll of Endless Speed and the second Earthshaker (288900).
	- Season of Discovery's own items (absent from both QuestieDB's Classic table and its Forever corrections) are in this client's tables too, but never belong in this folder.
	- Some reworked items have no name in this client's ItemSparse table, so their trailing names come from QuestieDB.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.71139
	https://wago.tools/db2/ItemSparse?build=1.60.1.71139
	https://wago.tools/db2/ItemEffect?build=1.60.1.71139
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71139

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Sod/sodBaseItems.lua
]]
