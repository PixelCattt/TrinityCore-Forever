-- Hyjal Summit / Barrow Deeps early raids: fights closer to live (online data only, no invented mechanics).
-- Timers from DBM-Raids-Forever (DBM-Vanilla e330b09, 2026-12-12) where it has them; every other timer INFERRED and marked so.
-- Every spell is the client's own (71346 spell data) and named for that boss by DBM or the Journal; borrowed vanilla spells go.
--  Bandalar 249790: Wild Slash 14.3 s then 18.2-21.8; Entangling Roots 45.9 then every 60.7; Heaven's Wrath 49.5 then every 60.7
--    (Smash / Thunderclap removed). Force of Nature left out: it summons Treants (249823), no row or spells known for them.
--  Old Gloomlurker 250070: Mournful Blow 35.2 / 35.2; Gruesome Wail 15.8-19.4 then 15.8-36.4 (Head Smash removed).
--    Beseech the Mists left out: it summons Mist-Forgotten Horrors (257495), no row known.
--  Gharalis 250075: real Rotting Spit cast 1263726 (3 spits that land at random spots) 8.1-8.4 then 15.8-19.4; Boiling Scream
--    11.8-12.1 first; Reeking Miasma 14.0-15.7 then 16.9-22.8; Vicious Bite (INFERRED). Banshee phase (Kathris form) left out.
--  Kathris 250077: Soul Rip 1269555 replaces the bare Soul Siphon cast (Soul Rip puts the siphon on 5 players). Soul Tether left
--    out: its pull is client area triggers 40727/42867 we do not have.
--  Well of Sorrow 259866: Power Overwhelming 10.5 then 30.3. Summon Tears (Corrupted Tear 264891, no row) and the 240 s berserk
--    (no spell id in the data) left out.
--  Named spells with no timer anywhere, timers INFERRED: Battalion (Fel Kindling, Chaos Brand, Arcane Bloom, Slow Poison; Multi-
--    Shot / Mortal Strike removed), Sylvestris (Rain of Arrows), Stormwraith (Storm Leap, Ruination), Anara = Priestess of the
--    Eclipse (Lunar Fire), Minderel = Restoration of Ala'ro (Faerie Fire, Moonfire, Enfeeble), Stillwind (Pierce Armor; Multi-
--    Shot / Wing Clip removed), Nythus (Breath of Decay, Crushing Brambles; Cleave removed), Wild King (Savage Slam), Council
--    (Hurricane; Cleave removed), Amethrax (Crystal Breaker; Smash removed), Tangleclaw (Crushing Waters; Head Smash removed).
--  Spells that hit "every unit of an entry" around the caster only hit players (conditions), so they never hurt the boss or adds.
-- Ravus/Darlissa, Del'lynar, Sonya: no live spells known beyond what they have; unchanged. Safe to run again.

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `id` BETWEEN 20 AND 29 AND `entryorguid` IN (249787,249790,250070,250074,250075,250077,250078,253861,257638,259866,259904,259907,263564,8387004,8387013,8387015);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249790 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250070 AND `id` IN (1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250075 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250077 AND `id` IN (1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 263564 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250074 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250078 AND `id` IN (1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387013 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259907 AND `id` IN (1);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259904 AND `id` IN (0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249790,0,20,0,'',0,0,100,0,14300,14300,18200,21800,0,'',11,1250494,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Bandalar - Wild Slash (60 degree cone) at victim (DBM timers)'),
(249790,0,21,0,'',0,0,100,0,45900,45900,60700,60700,0,'',11,1250381,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bandalar - Entangling Roots on 5 players (DBM timers)'),
(249790,0,22,0,'',0,0,100,0,49500,49500,60700,60700,0,'',11,1250387,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bandalar - Heaven''s Wrath on 3 players (DBM timers)'),
(250070,0,20,0,'',0,0,100,0,35200,35200,35200,35200,0,'',11,1306438,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Mournful Blow on victim (DBM timers)'),
(250070,0,21,0,'',0,0,100,0,15800,19400,15800,36400,0,'',11,1271848,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Gruesome Wail (DBM timers)'),
(250075,0,20,0,'',0,0,100,0,8100,8400,15800,19400,0,'',11,1263726,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Rotting Spit, 3 spits at random spots (DBM timers)'),
(250075,0,21,0,'',0,0,100,0,11800,12100,20000,30000,0,'',11,1263086,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Boiling Scream (first DBM, repeat INFERRED)'),
(250075,0,22,0,'',0,0,100,0,14000,15700,16900,22800,0,'',11,1298627,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Reeking Miasma on 3 players (DBM timers)'),
(250075,0,23,0,'',0,0,100,0,6000,9000,10000,14000,0,'',11,1263129,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Vicious Bite on victim (timer INFERRED)'),
(250077,0,20,0,'',0,0,100,0,8000,12000,20000,25000,0,'',11,1269555,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Soul Rip on 5 players (timer INFERRED)'),
(259866,0,20,0,'',0,0,100,0,10500,10500,30300,30300,0,'',11,1311134,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Well of Sorrow - Power Overwhelming on 3 players (DBM timers)'),
(263564,0,20,0,'',0,0,100,0,8000,12000,20000,25000,0,'',11,1290729,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Fel Kindling on 4 players (timer INFERRED)'),
(263564,0,21,0,'',0,0,100,0,5000,8000,12000,16000,0,'',11,1290793,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Chaos Brand on victim (timer INFERRED)'),
(263564,0,22,0,'',0,0,100,0,15000,20000,25000,30000,0,'',11,1291383,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Arcane Bloom on a random target (timer INFERRED)'),
(263564,0,23,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1294208,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Slow Poison on victim (timer INFERRED)'),
(257638,0,20,0,'',0,0,100,0,10000,14000,20000,25000,0,'',11,1272606,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Rain of Arrows on a random target (timer and caster INFERRED)'),
(8387004,0,20,0,'',0,0,100,0,12000,16000,20000,25000,0,'',11,1272962,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stormwraith - Storm Leap (timer and caster INFERRED)'),
(8387004,0,21,0,'',0,0,100,0,25000,30000,40000,45000,0,'',11,1272973,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stormwraith - Ruination curse on 8 players (timer and caster INFERRED)'),
(249787,0,20,0,'',0,0,100,0,8000,10000,20000,25000,0,'',11,1270650,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anara Chillwind (Priestess of the Eclipse) - Lunar Fire on the tank (timer INFERRED)'),
(253861,0,20,0,'',0,0,100,0,5000,8000,25000,30000,0,'',11,1288561,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Elder Minderel (Ala''ro) - Faerie Fire on victim (timer INFERRED)'),
(253861,0,21,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1331079,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Elder Minderel (Ala''ro) - Moonfire on 7 players (timer INFERRED)'),
(253861,0,22,0,'',0,0,100,0,20000,25000,30000,35000,0,'',11,1288558,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Elder Minderel (Ala''ro) - Enfeeble on 4 players (timer INFERRED)'),
(250074,0,20,0,'',0,0,100,0,6000,9000,15000,20000,0,'',11,1288908,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Pierce Armor on victim (timer INFERRED)'),
(250078,0,20,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1315237,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Breath of Decay (90 degree cone) at victim (timer INFERRED)'),
(250078,0,21,0,'',0,0,100,0,15000,20000,25000,30000,0,'',11,1271000,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Crushing Brambles on victim (timer INFERRED)'),
(8387015,0,20,0,'',0,0,100,0,8000,12000,14000,18000,0,'',11,1269877,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'The Wild King - Savage Slam on victim (timer INFERRED)'),
(8387013,0,20,0,'',0,0,100,0,10000,14000,20000,25000,0,'',11,1289130,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Council of Thorns - Hurricane on a random target (timer and caster INFERRED)'),
(259907,0,20,0,'',0,0,100,0,10000,14000,16000,20000,0,'',11,1322304,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Amethrax - Crystal Breaker (45 degree cone) at victim (timer INFERRED)'),
(259904,0,20,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1301177,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Crushing Waters on victim (timer INFERRED)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (1271848,1263086,1293569,1293537,1290729,1272962,1272973,1269585) AND `ConditionTypeOrReference` = 31;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1271848,0,0,31,0,4,0,0,0,0,0,'','Gruesome Wail - players only'),
(13,4,1263086,0,0,31,0,4,0,0,0,0,0,'','Boiling Scream interrupt - players only'),
(13,1,1293569,0,0,31,0,4,0,0,0,0,0,'','Merciless Flood - players only'),
(13,16,1293537,0,0,31,0,4,0,0,0,0,0,'','Power Overwhelming burst - players only'),
(13,3,1290729,0,0,31,0,4,0,0,0,0,0,'','Fel Kindling - players only'),
(13,3,1272962,0,0,31,0,4,0,0,0,0,0,'','Storm Leap - players only'),
(13,1,1272973,0,0,31,0,4,0,0,0,0,0,'','Ruination - players only'),
(13,1,1269585,0,0,31,0,4,0,0,0,0,0,'','Dreadful Screech - players only');
