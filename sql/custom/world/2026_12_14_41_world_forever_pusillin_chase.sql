-- Pusillin (14354), Dire Maul East: the whole chase, not only its first leg (Discord 12-14, bolcheto: "inactive after the first time
-- you talk with him", so no Crescent Key).
-- Our SmartAI came from VMaNGOS by a script that only carried over the first gossip step (menu 5709: talk, run path 400, end).
-- VMaNGOS itself (sql/old_migrations/20201005212100_world.sql) chains five gossip menus 5709-5713: after each run Pusillin wanders,
-- takes his gossip flag back and the next talk shows the next menu; the 5th turns him hostile (faction 16), he buffs himself with
-- Spirit of Runn Tum (22735) and calls five Wildspawn Imps (13276). The Crescent Key (18249, 100%) is in his loot already.
-- Here it is in SmartAI. The default menu stays 5709; event phases 1-4 send menus 5710-5713 from gossip hello. Paths 820004000,
-- 820004010 and 820004020 are VMaNGOS paths 400/401/402, already in the world (2026_09_28_15). Points, texts and spells as VMaNGOS.
-- Not from VMaNGOS: Pusillin drops his gossip flag on the 4th run too and takes it back when he gets there (VMaNGOS kept it while
-- he ran, so the last menu could start the fight halfway), and he attacks the player who picked the last option.
-- Safe to run again.

DELETE FROM `smart_scripts` WHERE `entryorguid`=14354 AND `source_type`=0 AND `id` BETWEEN 3 AND 30;
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 1435400 AND 1435404 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(14354, 0, 3, 4, '', 62, 0, 100, 0, 5709, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5709 option 0 - Close gossip'),
(14354, 0, 4, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 1435400, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5709 option 0 - Run stage 1 (start the chase)'),
(14354, 0, 5, 0, '', 64, 1, 100, 0, 0, 0, 0, 0, 0, '', 98, 5710, 6878, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip hello (stage 1 done) - Send gossip menu 5710'),
(14354, 0, 6, 7, '', 62, 1, 100, 0, 5710, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5710 option 0 - Close gossip'),
(14354, 0, 7, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 1435401, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5710 option 0 - Run stage 2'),
(14354, 0, 8, 0, '', 64, 2, 100, 0, 0, 0, 0, 0, 0, '', 98, 5711, 6879, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip hello (stage 2 done) - Send gossip menu 5711'),
(14354, 0, 9, 10, '', 62, 2, 100, 0, 5711, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5711 option 0 - Close gossip'),
(14354, 0, 10, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 1435402, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5711 option 0 - Run stage 3'),
(14354, 0, 11, 0, '', 64, 4, 100, 0, 0, 0, 0, 0, 0, '', 98, 5712, 6880, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip hello (stage 3 done) - Send gossip menu 5712'),
(14354, 0, 12, 13, '', 62, 4, 100, 0, 5712, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5712 option 0 - Close gossip'),
(14354, 0, 13, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 1435403, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5712 option 0 - Run stage 4'),
(14354, 0, 14, 0, '', 64, 8, 100, 0, 0, 0, 0, 0, 0, '', 98, 5713, 6881, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip hello (stage 4 done) - Send gossip menu 5713'),
(14354, 0, 15, 16, '', 62, 8, 100, 0, 5713, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5713 option 0 - Close gossip'),
(14354, 0, 16, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 1435404, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Gossip 5713 option 0 - Run stage 5 (fight)'),
(14354, 0, 17, 18, '', 58, 1, 100, 0, 0, 820004000, 0, 0, 0, '', 82, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004000 ended - Add gossip flag'),
(14354, 0, 18, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 89, 5, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004000 ended - Wander 5 yards'),
(14354, 0, 19, 20, '', 58, 2, 100, 0, 0, 820004010, 0, 0, 0, '', 82, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004010 ended - Add gossip flag'),
(14354, 0, 20, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 89, 5, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004010 ended - Wander 5 yards'),
(14354, 0, 21, 22, '', 58, 4, 100, 0, 0, 820004020, 0, 0, 0, '', 82, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004020 ended - Add gossip flag'),
(14354, 0, 22, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 89, 5, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Path 820004020 ended - Wander 5 yards'),
(14354, 0, 23, 0, '', 34, 8, 100, 0, 8, 1, 0, 0, 0, '', 82, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Reached the lower courtyard - Add gossip flag'),
(1435400, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 1 - Say line 0'),
(1435400, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 1 - Remove gossip flag'),
(1435400, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 22, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 1 - Set event phase 1'),
(1435400, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 59, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 1 - Set run'),
(1435400, 9, 4, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 53, 1, 820004000, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 1 - Start path 820004000'),
(1435401, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 2 - Say line 1'),
(1435401, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 2 - Remove gossip flag'),
(1435401, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 22, 2, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 2 - Set event phase 2'),
(1435401, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 59, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 2 - Set run'),
(1435401, 9, 4, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 53, 1, 820004010, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 2 - Start path 820004010'),
(1435402, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 2, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 3 - Say line 2'),
(1435402, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 3 - Remove gossip flag'),
(1435402, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 22, 3, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 3 - Set event phase 3'),
(1435402, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 59, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 3 - Set run'),
(1435402, 9, 4, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 53, 1, 820004020, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 3 - Start path 820004020'),
(1435403, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 3, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 4 - Say line 3'),
(1435403, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 4 - Remove gossip flag'),
(1435403, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 22, 4, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 4 - Set event phase 4'),
(1435403, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 59, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 4 - Set run'),
(1435403, 9, 4, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 69, 1, 0, 0, 0, 0, 0, 0, '', 8, 0, 0, 0, 0, '', 12.7601, -706.1670, -12.6426, 2.9920, 'Pusillin - Stage 4 - Run to the lower courtyard'),
(1435404, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 101, 0, 0, 0, 0, 0, 0, 0, '', 8, 0, 0, 0, 0, '', 18.1900, -701.1500, -12.6400, 0.0000, 'Pusillin - Stage 5 - Set home position'),
(1435404, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 4, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Say line 4'),
(1435404, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Remove gossip flag'),
(1435404, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 22, 5, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Set event phase 5'),
(1435404, 9, 4, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 16, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Set faction 16 (hostile)'),
(1435404, 9, 5, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 11, 22735, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Cast Spirit of Runn Tum'),
(1435404, 9, 6, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 12, 13276, 7, 0, 0, 4, 0, 0, '', 8, 0, 0, 0, 0, '', 8.2167, -668.3590, -12.5593, 5.6723, 'Pusillin - Stage 5 - Summon Wildspawn Imp 1 (attacks the player)'),
(1435404, 9, 7, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 12, 13276, 7, 0, 0, 4, 0, 0, '', 8, 0, 0, 0, 0, '', 15.2662, -675.4450, -12.5593, 5.3232, 'Pusillin - Stage 5 - Summon Wildspawn Imp 2 (attacks the player)'),
(1435404, 9, 8, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 12, 13276, 7, 0, 0, 4, 0, 0, '', 8, 0, 0, 0, 0, '', 22.6441, -682.0620, -12.5593, 0.1047, 'Pusillin - Stage 5 - Summon Wildspawn Imp 3 (attacks the player)'),
(1435404, 9, 9, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 12, 13276, 7, 0, 0, 4, 0, 0, '', 8, 0, 0, 0, 0, '', 22.1026, -698.0830, -12.5593, 4.5902, 'Pusillin - Stage 5 - Summon Wildspawn Imp 4 (attacks the player)'),
(1435404, 9, 10, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 12, 13276, 7, 0, 0, 4, 0, 0, '', 8, 0, 0, 0, 0, '', 13.0535, -708.6300, -12.5593, 5.8992, 'Pusillin - Stage 5 - Summon Wildspawn Imp 5 (attacks the player)'),
(1435404, 9, 11, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 49, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0.0000, 0.0000, 0.0000, 0.0000, 'Pusillin - Stage 5 - Attack the player');

DELETE FROM `creature_text` WHERE `CreatureID`=14354 AND `GroupID` BETWEEN 1 AND 4;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(14354, 1, 0, 'Chase me if you dare! I run without a care!', 12, 0, 100, 0, 0, 0, 0, 9353, 0, 'Pusillin - chase line 1'),
(14354, 2, 0, 'Why would you ever want to harm me!? Come. Friends we can be!', 12, 0, 100, 0, 0, 0, 0, 9357, 0, 'Pusillin - chase line 2'),
(14354, 3, 0, 'DIE?! You make Pusillin cry!', 12, 0, 100, 0, 0, 0, 0, 9360, 0, 'Pusillin - chase line 3'),
(14354, 4, 0, 'Say hello to my little friends!', 12, 0, 100, 0, 0, 0, 0, 9363, 0, 'Pusillin - chase line 4');
