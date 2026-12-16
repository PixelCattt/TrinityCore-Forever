-- Barrow Deeps trash spells (r27 gave them plain melee): the spells each one cast in live combat logs, EG Link data of client
-- 71346 collected to 14 Dec (data from Efficient Games, https://efficient.games, licensed under CC BY 4.0).
-- INFERRED: timers. EG gives casts per kill, not times, so each spell repeats about every 30 s / (casts per kill), 4-30 s, the
-- first cast at half that; heals go on a hurt friend below 50%; Rage of the Blackmaw (one per kill) at 30% health; Curative
-- Spores on aggro. Targets follow the spell (self-centred area at self, single-target at the victim, charges and curses at a
-- random player). Left out:
-- Blackmaw Totemic 1299898 Healing Ward: summons a ward we have no data for;
-- Blackmaw Totemic 1299900 Fire Nova Totem: summons Fire Nova Totem (no data);
-- Blackmaw Ursa 1299778 Furious Swipes: swing replacement (41 per kill);
-- Deepscar Seer 1300595 Fury of the Deep Scar: pulsing buff (1442 casts), no script;
-- Doomed Naturalist 1283843 Lunar Cascade: dummy effect only;
-- Fel Imp 9053 Fireball: Fel Imp not spawned.
-- Safe to run again.
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (260154,260433,265694,265713,266590,266592,266595,266598,266605,267528,267530,267531,267532,267533,267535,267799,267834,271356,271405,271411);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (260154,260433,265694,265713,266590,266592,266595,266598,266605,267528,267530,267531,267532,267533,267535,267799,267834,271356,271405,271411);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260154,0,0,0,'',0,0,100,0,6000,9000,12000,18000,0,'',11,1300193,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Frost Giant - Frost Nova (2.0 casts per kill live)'),
(260433,0,0,0,'',4,0,100,0,0,0,0,0,0,'',11,1295371,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungal Abomination - Curative Spores on aggro'),
(265694,0,0,0,'',0,0,100,0,3600,5400,7200,10800,0,'',11,28431,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Deathvenom Crawler - Poison Charge (3.3 casts per kill live)'),
(265713,0,0,0,'',0,0,100,0,3200,4800,6400,9600,0,'',11,5568,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungal Brute - Trample (3.8 casts per kill live)'),
(265713,0,1,0,'',0,0,100,0,5333,8000,10666,16000,0,'',11,30121,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Fungal Brute - Forceful Howl (2.2 casts per kill live)'),
(265713,0,2,0,'',4,0,100,0,0,0,0,0,0,'',11,1295371,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungal Brute - Curative Spores on aggro'),
(266590,0,0,0,'',0,0,100,0,2400,3600,4800,7200,0,'',11,18944,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Deepscar Yeti - Smash (5.0 casts per kill live)'),
(266590,0,1,0,'',0,0,100,0,3272,4909,6545,9818,0,'',11,18945,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Deepscar Yeti - Knock Away (3.7 casts per kill live)'),
(266592,0,0,0,'',0,0,100,0,2545,3818,5090,7636,0,'',11,1334651,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Deepscar Wendigo - Frost Breath (4.7 casts per kill live)'),
(266595,0,0,0,'',74,0,100,0,0,50,3692,5538,40,'',11,1300581,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Deepscar Seer - Regrowth on a hurt friend below 50% (6.5 casts per kill live)'),
(266598,0,0,0,'',0,0,100,0,10000,15000,20000,30000,0,'',11,1300625,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Deepscar Brute - War Stomp (1.2 casts per kill live)'),
(266598,0,1,0,'',0,0,100,0,3333,5000,6666,10000,0,'',11,1300626,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Deepscar Brute - Cleave (3.6 casts per kill live)'),
(266605,0,0,0,'',0,0,100,0,6000,9000,12000,18000,0,'',11,1300429,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Deepfrost Matriarch - Poison Charge (2.0 casts per kill live)'),
(267528,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,1299877,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Avenger - Rage of the Blackmaw at 30% health (once per kill live)'),
(267528,0,1,0,'',0,0,100,0,4000,6000,8000,12000,0,'',11,1299880,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Blackmaw Avenger - Charge (3.0 casts per kill live)'),
(267530,0,0,0,'',0,0,100,0,8000,12000,16000,24000,0,'',11,1299893,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackmaw Augur - Curse of Weakness (1.5 casts per kill live)'),
(267530,0,1,0,'',0,0,100,0,4800,7200,9600,14400,0,'',11,1299896,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Augur - Shadow Bolt Volley (2.5 casts per kill live)'),
(267531,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,11976,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackmaw Defender - Strike (8.0 casts per kill live)'),
(267531,0,1,0,'',2,0,100,1,0,30,0,0,0,'',11,1299877,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Defender - Rage of the Blackmaw at 30% health (once per kill live)'),
(267531,0,2,0,'',0,0,100,0,3000,4500,6000,9000,0,'',11,1334689,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackmaw Defender - Rend Flesh (4.0 casts per kill live)'),
(267532,0,0,0,'',0,0,100,0,3219,4829,6439,9658,0,'',11,1299956,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Shaman - Bloodlust (3.7 casts per kill live)'),
(267532,0,1,0,'',74,0,100,0,0,50,9428,14142,40,'',11,1299958,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Blackmaw Shaman - Healing Wave on a hurt friend below 50% (2.5 casts per kill live)'),
(267533,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1299876,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackmaw Warrior - Mortal Wound (10.8 casts per kill live)'),
(267533,0,1,0,'',2,0,100,1,0,30,0,0,0,'',11,1299877,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Warrior - Rage of the Blackmaw at 30% health (once per kill live)'),
(267535,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,1299877,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Blackmaw Ursa - Rage of the Blackmaw at 30% health (once per kill live)'),
(267799,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1299952,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackmaw Hunter - Shoot (21.4 casts per kill live)'),
(267834,0,0,0,'',0,0,100,0,3000,4500,6000,9000,0,'',11,1300403,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Crystal Revenant - Shockwave (4.0 casts per kill live)'),
(267834,0,1,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1300405,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Crystal Revenant - Crystal Shock (7.5 casts per kill live)'),
(271356,0,0,0,'',0,0,100,0,6000,9000,12000,18000,0,'',11,1334648,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stone Giant - Smash (2.0 casts per kill live)'),
(271356,0,1,0,'',0,0,100,0,2400,3600,4800,7200,0,'',11,1334649,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Stone Giant - Knock Away (5.0 casts per kill live)'),
(271405,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,1299877,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Legashi Spiritcaller - Rage of the Blackmaw at 30% health (once per kill live)'),
(271405,0,1,0,'',0,0,100,0,2625,3937,5250,7875,0,'',11,1308855,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Legashi Spiritcaller - Banish (4.6 casts per kill live)'),
(271405,0,2,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1308856,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Legashi Spiritcaller - Curse of Doom (7.9 casts per kill live)'),
(271411,0,0,0,'',0,0,100,0,1600,2400,3200,4800,0,'',11,1308667,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Legashi Warlock - Shadow Bolt (10.2 casts per kill live)'),
(271411,0,1,0,'',0,0,100,0,2222,3333,4444,6666,0,'',11,1308668,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Legashi Warlock - Curse of Blood (5.4 casts per kill live)');
