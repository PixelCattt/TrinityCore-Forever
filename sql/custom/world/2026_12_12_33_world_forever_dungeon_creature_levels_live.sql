-- Dungeon creature levels as live Forever shows them. Safe to run again.
-- Live levels: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creatures (combat logs).
-- Changed: levels seen on at least a tenth of the live sightings, turned into our level rows.

-- 1) Creature levels (creature_classic_level), live range next to ours in the comment.
DELETE FROM `creature_classic_level` WHERE `entry` IN (4275,10000,636,1725,6021,6168,6223,8324,7786,8929,9436,10482,11258,10385,10408,14396,255071,269133,269467,248216,258516,255997,271780,271784,256035);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(4275,24,24),
(10000,24,24),
(636,19,21),
(1725,17,18),
(6021,30,30),
(6168,30,30),
(6223,29,30),
(8324,50,51),
(7786,46,46),
(8929,59,59),
(9436,54,54),
(10482,58,59),
(11258,58,59),
(10385,55,57),
(10408,56,58),
(14396,61,61),
(255071,24,26),
(269133,29,31),
(269467,30,30),
(248216,58,58),
(258516,56,57),
(255997,50,50),
(271780,48,49),
(271784,48,49),
(256035,19,19);
-- Archmage Arugal 4275; Arugal 10000; Defias Blackguard 636; Defias Watchman 1725; Boar Spirit 6021; Roogug 6168; Leprous Defender 6223; Atal'ai Skeleton 8324; Skeleton of Zum'rah 7786; Princess Moira Bronzebeard 8929; Spawn of Bael'Gar 9436; Risen Lackey 10482; Frail Skeleton 11258
-- Ghostly Citizen 10385; Rockwing Gargoyle 10408; Eye of Immol'thar 14396; Sewer Fiend 255071; Skeleton 269133; Arcane Manaling 269467; Feral Spirit 248216; Blackmaw Druid 258516; Tidemistress Ca'zass 255997; Defias Mercenary 271780; Alcaz Jailer 271784; Viktor the Vile 256035

-- 2) Summons: on live these come at their summoner's own level (Obsidian Shard 42 from a 42 Sentinel, Summoned Water
--    Elemental 57-58 from 57-58 Crimson Conjurors, Mindless Skeleton 62 from Rivendare 62, Risen Lackey 58-59 from 58-59
--    Dark Summoners, Noxxion's Spawn 48 from Noxxion 48, Undead Scarab 60 from Nerub'enkan 60); the VMaNGOS offsets put
--    them 2 to 7 levels lower.
UPDATE `spell_classic_summon_level` SET `level_offset`=0 WHERE `spell_id` IN (10061,17162,17475,17476,17477,17478,17479,17480,17618,21707,17235);
