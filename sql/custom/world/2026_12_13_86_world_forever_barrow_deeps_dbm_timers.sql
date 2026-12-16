-- Barrow Deeps (raid 3052): boss timers from DBM-Raids-Forever (DBM-Vanilla 923191936, 13 Dec 2026; facts only: spell ids and
-- timers). Elder Tangleclaw Chain Lightning first 5.7-5.8 s then 12.2-15.8 s; Khalith the Dreadspinner Dreadful Pierce
-- 1292327 on the tank, first 8.9-10.8 s then 13.3-17.0 s; Amethrax Geode Pulse first 5.9 s then every 12.1 s, Crystal Breaker
-- every 9.7 s; Well of Sorrow Merciless Flood hit first 23.8-27.2 s then 23.0-31.7 s (the cast starts 2.0 s before the hit),
-- Berserk at 240 s.
-- INFERRED: DBM gives cooldowns (earliest time), so repeats get a small upper range; Crystal Breaker's first cast at the pull
-- stays as before; Berserk uses the common Berserk spell 26662 (DBM names no spell).
-- Left out (no data for the adds or no damage effect): Tangleclaw's Summon Totem (Fire/Water/Wind totems 267487-267489),
-- Khalith's Fixate / Coiled Gallows and Broodweaver Arrax 271308 (second boss of that fight, not in our data; Ruinous Blight),
-- Amethrax's Attunement / Expulsion (dummy spells) and Unstable Amethyst, Well's Summon Tears (Corrupted Tear 264891).
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 259904 AND `id` = 1) OR (`entryorguid` = 259902 AND `id` = 20) OR (`entryorguid` = 259907 AND `id` IN (20,22)) OR (`entryorguid` = 259866 AND `id` IN (1,21)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259904,0,1,0,'',0,0,100,0,5700,5800,12200,15800,0,'',11,1302131,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Chain Lightning on a random target (DBM timers)'),
(259902,0,20,0,'',0,0,100,0,8900,10800,13300,17000,0,'',11,1292327,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Khalith the Dreadspinner - Dreadful Pierce on the tank (DBM timers)'),
(259907,0,20,0,'',0,0,100,0,10000,14000,9700,11000,0,'',11,1322304,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Amethrax - Crystal Breaker (45 degree cone) at victim (DBM: every 9.7 s)'),
(259907,0,22,0,'',0,0,100,0,5900,5900,12100,13000,0,'',11,1305867,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Amethrax - Geode Pulse, raid damage plus a dot (DBM: first 5.9 s, every 12.1 s)'),
(259866,0,1,0,'',0,0,100,0,21800,25200,23000,31700,0,'',11,1293569,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Well of Sorrow - Merciless Flood (DBM: hit 23.8-27.2 s, then 23.0-31.7 s; cast 2 s before)'),
(259866,0,21,0,'',0,0,100,0,240000,240000,0,0,0,'',11,26662,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Well of Sorrow - Berserk at 4 min (DBM berserk timer)');
