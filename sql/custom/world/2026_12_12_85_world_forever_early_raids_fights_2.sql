-- Hyjal Summit / Barrow Deeps early raids, r15: more of the fights from DBM-Raids-Forever (DBM-Vanilla e330b09) notes.
--  Kathris the Haunted 250077: starts at ~40% health; Soul Tether at 30.7-32.8%, 19.6-22.8%, 10.0-10.7% puts Soul Rip on
--    5, then 8, then 10 players (1269555 / 1286298 / 1286299). r14's Soul Rip on a timer is replaced by these health steps.
--    The Soul Tether cast itself stays out (its 30 s pull is client area triggers 40727/42867 we do not have), and so do the
--    Fragmented Souls it leaves (no creature row). Her other casts per DBM: Shrouding Bolt, Shriek, Haunt (timers INFERRED).
--  Amethrax 259907: Jagged Wounds (tank debuff) follows each Crystal Breaker hit, as DBM notes.
--  Time-Lost Battalion 263564: Fel Fire and Curse of the Mountain, named in DBM (timers INFERRED).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250077 AND `id` BETWEEN 20 AND 29;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259907 AND `id` = 21;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 263564 AND `id` IN (24,25);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250077,0,21,0,'',4,0,100,0,0,0,0,0,0,'',142,40,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - starts the fight at 40% health (DBM: she starts at ~40%)'),
(250077,0,22,0,'',2,0,100,1,0,32,0,0,0,'',11,1269555,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - first Soul Tether at 30.7-32.8%: Soul Rip on 5 players (DBM)'),
(250077,0,23,0,'',2,0,100,1,0,21,0,0,0,'',11,1286298,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - second Soul Tether at 19.6-22.8%: Soul Rip on 8 players (DBM)'),
(250077,0,24,0,'',2,0,100,1,0,10,0,0,0,'',11,1286299,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - third Soul Tether at 10.0-10.7%: Soul Rip on 10 players (DBM)'),
(250077,0,25,0,'',0,0,100,0,3000,6000,8000,12000,0,'',11,1269404,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Shrouding Bolt on victim (DBM names it hers; timer INFERRED)'),
(250077,0,26,0,'',0,0,100,0,10000,14000,18000,24000,0,'',11,1269546,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Shriek (DBM names it hers; timer INFERRED)'),
(250077,0,27,0,'',0,0,100,0,15000,20000,25000,30000,0,'',11,1269872,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Haunt channel (DBM names it hers; timer INFERRED)'),
(259907,0,21,0,'',31,0,100,0,1322304,0,0,0,0,'',11,1303673,2,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Amethrax - Jagged Wounds on each player Crystal Breaker hits (DBM: the debuff comes from Crystal Breaker)'),
(263564,0,24,0,'',0,0,100,0,12000,16000,20000,25000,0,'',11,1313148,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Fel Fire on victim (DBM names it; timer INFERRED)'),
(263564,0,25,0,'',0,0,100,0,18000,24000,30000,35000,0,'',11,1313152,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Curse of the Mountain on a random target (DBM names it; timer INFERRED)');
