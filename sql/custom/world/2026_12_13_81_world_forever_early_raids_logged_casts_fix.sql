-- r20 fix (r22): a SmartAI timer only counts down while its phase is active, so the Umbral (Anara) and
-- Basaltus/Astraea (Battalion) timers now count from the phase change, not the pull; Mass Insect Swarm is cast at the
-- victim (its slow effect needs an enemy target; a self cast was refused). Same rows as 2026_12_13_80 otherwise.
-- Hyjal Summit / Barrow Deeps early raids, r20: casts from Warcraft Logs top kills (lorrgs boss pages, gitarrg/lorrgs
-- lorgs/data/expansions/forever/raids, read 13 Dec; facts only: which boss casts what, and the phase times they note).
-- Every spell here is one the logs show that boss casting, and works from the client data alone. Timers INFERRED unless
-- marked from the logs. Left out (need data we lack: summoned adds, area triggers, shapeshift creatures or a script):
-- Wild King forms + Convoke + Savage Slam charge, Council treants/Hurricane/Baelin (4th druid), Nythus Unstable Dream,
-- Minderel Huntress adds/Cyclone/Crystallize, Battalion Metamorphosis/Boulder Toss/Aegis/Arcane Bloom (no duration, no end flag), Stillwind Freezing Arrow,
-- Anara Starfall/Astral Bulwark, Amethrax Attunement/Expulsion, Chillhowl Stalagmite, Tangleclaw totems, Khalith Gallows,
-- Kathris Shadow Vent (no duration and no end-of-encounter flag: would never wear off).
-- Changes: Anara gets her Lunar half (Lunar Mark/Fire) then Umbral half after ~60 s (Umbral Mark/Fire); Frostbolt Volley
-- and Frost Nova (not hers) go. Battalion runs its three waves (Vaelorian, Basaltus ~40 s, Astraea ~95 s). Ruination moves
-- to Sylvestris; Stormwraith gets the real Storm Leap (leap) and Rupture. Council: Starsong (Mass Insect Swarm, Starsurge),
-- Mave (Tranquility); Thornspike/Thorncurse (not theirs) go. Dreamfall moves from Nythus to the Wild King (~205 s), who also
-- gets Chain Lightning and Malignancy. Nythus gets Dreamless Waking at ~82 s. Stillwind: Multi-Shot and Serrated Barb.
-- Amethrax: Geode Pulse. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` IN (0,1,2,3,4,20,21,22,23,24,25,26,27,28,29);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 263564 AND `id` IN (20,21,22,23,24,25,26,27,28,29);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 257638 AND `id` IN (21,22,23);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387004 AND `id` IN (20,21);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387011 AND `id` IN (0,20,21);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387012 AND `id` IN (0,20);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387015 AND `id` IN (21,22,23);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250078 AND `id` IN (0,22);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250074 AND `id` IN (21,22);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259907 AND `id` IN (22);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249787,0,20,0,'',4,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar half from the pull (logs)'),
(249787,0,21,0,'',0,0,100,1,60000,60000,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral half after ~60 s (logs: Astral Bulwark ~60 s)'),
(249787,0,22,0,'',0,1,100,0,6000,8000,15000,18000,0,'',11,1271351,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Mark (timer INFERRED)'),
(249787,0,23,0,'',0,1,100,0,8000,10000,20000,25000,0,'',11,1270650,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Fire on the tank (timer INFERRED)'),
(249787,0,24,0,'',0,2,100,0,3000,6000,15000,18000,0,'',11,1271352,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Mark (timer INFERRED)'),
(249787,0,25,0,'',0,2,100,0,5000,10000,20000,25000,0,'',11,1270651,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Fire on the tank (timer INFERRED)'),
(249787,0,26,0,'',0,0,100,0,30000,35000,40000,45000,0,'',11,1288388,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Cascade (timer INFERRED)'),
(263564,0,20,0,'',4,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Vaelorian wave from the pull (logs)'),
(263564,0,21,0,'',0,0,100,1,40000,40000,0,0,0,'',22,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Basaltus wave ~40 s (logs)'),
(263564,0,22,0,'',0,0,100,1,95000,95000,0,0,0,'',22,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Astraea wave ~95 s (logs)'),
(263564,0,23,0,'',0,1,100,0,8000,12000,20000,25000,0,'',11,1290729,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Vaelorian: Fel Kindling on 4 players (timer INFERRED)'),
(263564,0,24,0,'',0,1,100,0,5000,8000,12000,16000,0,'',11,1290793,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Vaelorian: Chaos Brand (timer INFERRED)'),
(263564,0,25,0,'',0,2,100,0,5000,10000,20000,25000,0,'',11,1291107,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Basaltus: Avalanche Wave (timer INFERRED)'),
(263564,0,26,0,'',0,2,100,0,10000,15000,25000,30000,0,'',11,1313152,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Basaltus: Curse of the Mountain (timer INFERRED)'),
(263564,0,28,0,'',0,4,100,0,3000,7000,12000,16000,0,'',11,1291146,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Astraea: Phasic Rend on the tank (timer INFERRED)'),
(263564,0,29,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1294208,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Slow Poison on victim (timer INFERRED)'),
(257638,0,21,0,'',0,0,100,0,25000,30000,40000,45000,0,'',11,1272973,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Ruination curse on 8 players (timer INFERRED)'),
(257638,0,22,0,'',0,0,100,0,6000,9000,12000,16000,0,'',11,1272758,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Ricochet on a random target (timer INFERRED)'),
(257638,0,23,0,'',0,0,100,0,14000,18000,20000,25000,0,'',11,1272771,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Charged Shot on her target (timer INFERRED)'),
(8387004,0,20,0,'',0,0,100,0,12000,16000,20000,25000,0,'',11,1272959,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stormwraith - Storm Leap: leaps to a player, slows round them (timer INFERRED)'),
(8387004,0,21,0,'',0,0,100,0,6000,9000,14000,18000,0,'',11,1272982,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Stormwraith - Rupture bleed on victim (timer INFERRED)'),
(8387011,0,20,0,'',0,0,100,0,8000,12000,25000,30000,0,'',11,1289133,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Council of Thorns - Lady Starsong: Mass Insect Swarm (timer INFERRED)'),
(8387011,0,21,0,'',0,0,100,0,4000,6000,8000,12000,0,'',11,1280472,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Council of Thorns - Lady Starsong: Starsurge (timer INFERRED)'),
(8387012,0,20,0,'',0,0,100,0,30000,35000,45000,50000,0,'',11,1280634,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Council of Thorns - Mave Whisperwind: Tranquility, heals her allies (timer INFERRED)'),
(8387015,0,21,0,'',0,0,100,0,7000,10000,10000,14000,0,'',11,1269904,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'The Wild King - Chain Lightning (timer INFERRED)'),
(8387015,0,22,0,'',0,0,100,0,15000,20000,25000,30000,0,'',11,1269624,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Wild King - Malignancy (timer INFERRED)'),
(8387015,0,23,0,'',0,0,100,1,205000,205000,0,0,0,'',11,1269045,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Wild King - Dreamfall after Wild Form (~190 s + 15 s cast, logs), raid damage every 2 s to the end'),
(250078,0,22,0,'',0,0,100,1,82000,82000,0,0,0,'',11,1270648,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Dreamless Waking ~82 s: stunned, +100% damage taken 10 s (logs)'),
(250074,0,21,0,'',0,0,100,0,15000,20000,30000,35000,0,'',11,1288961,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Multi-Shot barrage, channelled cone (timer INFERRED)'),
(250074,0,22,0,'',0,0,100,0,8000,12000,15000,20000,0,'',11,1287976,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Serrated Barb, 15 s bleed (timer INFERRED)'),
(259907,0,22,0,'',0,0,100,0,12000,16000,20000,25000,0,'',11,1305867,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Amethrax - Geode Pulse, raid damage plus a dot (timer INFERRED)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (1269624,1269185,1291107,1272959) AND `ConditionTypeOrReference` = 31;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1269624,0,0,31,0,4,0,0,0,0,0,'','Malignancy - players only'),
(13,1,1269185,0,0,31,0,4,0,0,0,0,0,'','Dreamfall pulse - players only'),
(13,3,1291107,0,0,31,0,4,0,0,0,0,0,'','Avalanche Wave - players only'),
(13,1,1272959,0,0,31,0,4,0,0,0,0,0,'','Storm Leap (leap) - players only');
