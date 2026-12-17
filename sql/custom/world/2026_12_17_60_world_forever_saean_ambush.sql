-- Resupplying the Excavation (273, Loch Modan): Saean 1380 is killed by Huldar 2057 and Miran 1379 over and over.
-- He travels with them and only shows himself as a Dark Iron when the player arrives; Huldar's turn-in text: "But Saean... I would
-- never have suspected him to be one of their sympathizers." Faction 54 for good (2026_12_08_41, 2026_12_15_41) put an enemy six
-- yards from both. The captures it came from fit the minutes after he has turned.
-- The ambush that turns him hung on area trigger 171, which the 1.60 client does not have (see 2026_11_06_50), so it never ran.
--
-- Now: faction 57 again. A player with 273 in the log, not complete, within 20 yards of Huldar while Miran and Saean stand with him:
-- Saean says his line (broadcast text 192, also on Wowhead Forever), turns to faction 54, attacks Miran, and two Dark Iron
-- Ambushers 1981 come in. He is an Ironforge dwarf again after a reset or respawn.
-- Source: VMaNGOS at_huldar_miran (loch_modan.cpp, by Kampeador, GPL-2.0): same faction, spawns, 25 s and target.
-- Safe to run twice.

UPDATE `creature_template` SET `faction`=57, `AIName`='SmartAI' WHERE `entry`=1380;

DELETE FROM `creature_text` WHERE `CreatureID`=1380;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(1380,0,0,'Sorry, Huldar... But it seems I''ve misled you.',12,7,100,0,0,0,0,192,0,'Saean - Resupplying the Excavation');

-- Huldar: the ambush has to come before the credit, which completes the quest.
DELETE FROM `smart_scripts` WHERE `entryorguid`=2057 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`target_type`,`target_param1`,`target_param2`,`comment`) VALUES
(2057,0,0,0,10,0,100,0,1,20,1000,1000,1,45,1,1,19,1380,15,'Huldar - Player on Resupplying the Excavation within 20 yards - Set Data 1 1 on Saean'),
(2057,0,1,0,10,0,100,0,1,20,1000,1000,1,33,2057,0,7,0,0,'Huldar - Friendly player within 20 yards - Credit for Resupplying the Excavation');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=2057 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES
(22,1,2057,0,0,9,0,273,0,0,'Huldar - ambush only if the player is on Resupplying the Excavation (not complete)'),
(22,1,2057,0,0,29,1,1379,15,0,'Huldar - ambush only if Miran is here, alive (not on his escort)'),
(22,1,2057,0,0,29,1,1380,15,0,'Huldar - ambush only if Saean is here, alive');

-- Saean: id 0 is his old flee at 15 %.
DELETE FROM `smart_scripts` WHERE `entryorguid`=1380 AND `source_type`=0 AND `id` BETWEEN 1 AND 6;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1380,0,1,2,38,0,100,0,1,1,1,0,0,0,1,0,0,0,0,0,0,'Saean - On Data Set 1 1 - Say Line 0'),
(1380,0,2,3,61,0,100,0,0,0,2,54,0,0,1,0,0,0,0,0,0,'Saean - Linked - Set Faction 54'),
(1380,0,3,4,61,0,100,0,0,0,12,1981,1,25000,8,0,0,-5759.852051,-3441.279053,305.573212,2.174024,'Saean - Linked - Summon Dark Iron Ambusher'),
(1380,0,4,5,61,0,100,0,0,0,12,1981,1,25000,8,0,0,-5757.629883,-3437.680908,304.265106,2.610265,'Saean - Linked - Summon Dark Iron Ambusher'),
(1380,0,5,0,61,0,100,0,0,0,49,0,0,0,19,1379,15,0,0,0,0,'Saean - Linked - Attack Miran'),
(1380,0,6,0,25,0,100,0,0,0,2,0,0,0,1,0,0,0,0,0,0,'Saean - On Reset - Restore Faction');
