-- Dungeon boss spells that live Forever kills show and ours never cast. Safe to run again.
-- Live casts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creatures (combat logs).
-- Changed: counted per kill and turned into our timers.

-- Baron Rivendare: live shows three Shadow Bolts (17393, 17435, 17434: same spell data), about 3, 3 and 2 a kill;
-- ours cast only 17393. Timers INFERRED from those counts next to the 17393 timer.
DELETE FROM `smart_scripts` WHERE `entryorguid`=10440 AND `source_type`=0 AND `id` IN (10,11);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10440,0,10,0,0,0,100,0,7000,7000,10000,10000,11,17435,0,5,'EG live: Baron Rivendare - Shadow Bolt 17435, INFERRED timers'),
(10440,0,11,0,0,0,100,0,9000,9000,14000,16000,11,17434,0,5,'EG live: Baron Rivendare - Shadow Bolt 17434, INFERRED timers');

-- Ancient Stone Keeper: live casts both Sand Storms spells (10132 and 10094) together, every time; ours only 10132.
UPDATE `smart_scripts` SET `link`=1 WHERE `entryorguid`=7206 AND `source_type`=0 AND `id`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7206 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(7206,0,1,0,61,0,100,0,0,0,0,0,11,10094,0,1,'EG live: Ancient Stone Keeper - Sand Storms 10094 with 10132');

-- Pusillin: live casts Spirit of Runn Tum (22735, self buff) once each fight; ours never did. He only fights at the end of
-- his run, so cast it when the fight starts (INFERRED moment).
DELETE FROM `smart_scripts` WHERE `entryorguid`=14354 AND `source_type`=0 AND `id`=5;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(14354,0,5,0,4,0,100,0,0,0,0,0,11,22735,0,1,'EG live: Pusillin - Spirit of Runn Tum on aggro, INFERRED moment');
