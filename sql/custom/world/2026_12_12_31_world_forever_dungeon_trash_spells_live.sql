-- Dungeon trash (and a few small bosses) cast the spells live Forever kills show. Safe to run again.
-- Live casts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creatures (combat logs).
-- Changed: counted per kill and turned into our timers (all timers INFERRED from those counts and the usual fight length).
-- Spells live never shows are taken off (the Forever dungeon mobs had stand-in spells; Twilight's Hammer Ambassador had
-- the Twilight Emissary's list; some classic mobs had another rank of Cleave). New rows use ids 100+.

-- Zul'Lor (5716)
DELETE FROM `smart_scripts` WHERE `entryorguid`=5716 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(5716,0,100,0,0,100,0,4400,10300,9600,14400,11,5532,0,2,'EG live: Zul''Lor - Cleave in combat (1.6 a kill, INFERRED timer)');

-- Hukku's Succubus (8657)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8657 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=8657 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8657,0,100,0,0,100,0,4500,10500,12000,18000,11,11779,0,2,'EG live: Hukku''s Succubus - Lash of Pain in combat (1.0 a kill, INFERRED timer)'),
(8657,0,101,0,0,100,0,5000,11700,15000,22500,11,6358,0,5,'EG live: Hukku''s Succubus - Seduction in combat (0.8 a kill, INFERRED timer)');

-- Hukku's Imp (8658)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8658 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=8658 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8658,0,100,0,0,100,0,2100,5000,3500,5200,11,11762,0,2,'EG live: Hukku''s Imp - Firebolt in combat (4.6 a kill, INFERRED timer)');

-- Anvilrage Medic (8894)
DELETE FROM `smart_scripts` WHERE `entryorguid`=8894 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8894,0,100,0,16,100,0,13864,30,10000,15000,11,13864,0,7,'EG live: Anvilrage Medic - Power Word: Fortitude buffs a friend without it (5.1 a kill, INFERRED timer)');

-- Twilight Emissary (8913)
DELETE FROM `smart_scripts` WHERE `entryorguid`=8913 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8913,0,100,0,4,100,0,0,0,0,0,11,12544,0,1,'EG live: Twilight Emissary - Frost Armor on aggro (long buff) (0.6 a kill, INFERRED timer)');

-- Twilight's Hammer Ambassador (8915)
DELETE FROM `smart_scripts` WHERE `entryorguid`=8915 AND `source_type`=0 AND `id` IN (1,2,3,4,5,6);
DELETE FROM `smart_scripts` WHERE `entryorguid`=8915 AND `source_type`=0 AND `id` BETWEEN 100 AND 106;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8915,0,100,0,0,100,0,5400,12500,17700,26600,11,15096,0,2,'EG live: Twilight''s Hammer Ambassador - Flame Shock in combat (0.7 a kill, INFERRED timer)'),
(8915,0,101,0,16,100,0,6742,30,10000,15000,11,6742,0,7,'EG live: Twilight''s Hammer Ambassador - Bloodlust buffs a friend without it (0.4 a kill, INFERRED timer)'),
(8915,0,102,0,0,100,0,6800,15900,37200,55900,11,11980,0,5,'EG live: Twilight''s Hammer Ambassador - Curse of Weakness in combat (0.3 a kill, INFERRED timer)'),
(8915,0,103,0,0,100,0,6800,15900,37200,55900,11,15499,0,2,'EG live: Twilight''s Hammer Ambassador - Frost Shock in combat (0.3 a kill, INFERRED timer)'),
(8915,0,104,0,0,100,0,7200,16700,46600,69800,11,12248,0,5,'EG live: Twilight''s Hammer Ambassador - Amplify Damage in combat (0.3 a kill, INFERRED timer)'),
(8915,0,105,0,0,100,0,7200,16700,46600,69800,11,15500,0,2,'EG live: Twilight''s Hammer Ambassador - Shock in combat (0.3 a kill, INFERRED timer)'),
(8915,0,106,0,0,100,0,7400,17200,53200,79800,11,15501,0,2,'EG live: Twilight''s Hammer Ambassador - Earth Shock in combat (0.2 a kill, INFERRED timer)');

-- Weapon Technician (8920)
DELETE FROM `smart_scripts` WHERE `entryorguid`=8920 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(8920,0,100,0,9,100,0,5,30,2000,3000,11,15620,0,2,'EG live: Weapon Technician - Shoot at range 5-30 yd (1.4 a kill, INFERRED timer)');

-- Black Guard Sentry (10394)
DELETE FROM `smart_scripts` WHERE `entryorguid`=10394 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=10394 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10394,0,100,0,0,100,0,4100,9700,8300,12400,11,15623,0,2,'EG live: Black Guard Sentry - Cleave in combat (2.0 a kill, INFERRED timer)');

-- Chromatic Dragonspawn (10447)
DELETE FROM `smart_scripts` WHERE `entryorguid`=10447 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=10447 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10447,0,100,0,0,100,0,4600,10700,9400,14100,11,15663,0,2,'EG live: Chromatic Dragonspawn - Cleave in combat (1.9 a kill, INFERRED timer)');

-- Risen Construct (10488)
DELETE FROM `smart_scripts` WHERE `entryorguid`=10488 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10488,0,100,0,0,100,0,8000,18600,18700,28000,11,18765,0,1,'EG live: Risen Construct - Sweeping Strikes in combat (1.3 a kill, INFERRED timer)');

-- Death Knight Darkreaver (14516)
DELETE FROM `smart_scripts` WHERE `entryorguid`=14516 AND `source_type`=0 AND `id` IN (1,3);
DELETE FROM `smart_scripts` WHERE `entryorguid`=14516 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(14516,0,100,0,0,100,0,5000,8000,10000,15000,11,15754,0,2,'EG live: Death Knight Darkreaver - Cleave in combat (2 a kill, INFERRED timer)'),
(14516,0,101,0,0,100,0,15000,20000,20000,30000,11,429688,0,5,'EG live: Death Knight Darkreaver - Dominate Mind in combat (1.5 a kill, INFERRED timer)');

-- Warbringer Construct (278644)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=278644 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=278644 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(278644,0,100,0,0,100,0,9000,21000,22000,33000,11,15621,0,2,'EG live: Warbringer Construct - Skull Crack in combat (1.2 a kill, INFERRED timer)');

-- Tarantula (250488)
DELETE FROM `smart_scripts` WHERE `entryorguid`=250488 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(250488,0,100,0,0,100,0,7100,16500,18800,28200,11,745,0,5,'EG live: Tarantula - Web in combat (1.0 a kill, INFERRED timer)');

-- Highland Lurker (260804)
DELETE FROM `smart_scripts` WHERE `entryorguid`=260804 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(260804,0,100,0,0,100,0,6300,14700,13700,20500,11,1316489,0,2,'EG live: Highland Lurker - Highland Venom in combat (1.6 a kill, INFERRED timer)');

-- Legashi Subjugator (247235)
DELETE FROM `smart_scripts` WHERE `entryorguid`=247235 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=247235 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247235,0,100,0,0,100,0,4600,10700,12400,18500,11,9613,0,2,'EG live: Legashi Subjugator - Shadow Bolt in combat (1.0 a kill, INFERRED timer)'),
(247235,0,101,0,0,100,0,5500,12800,18500,27800,11,1310285,0,1,'EG live: Legashi Subjugator - Curse of the Satyr in combat (0.6 a kill, INFERRED timer)');

-- Blackmaw Berserker (247237)
DELETE FROM `smart_scripts` WHERE `entryorguid`=247237 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=247237 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247237,0,100,0,0,100,0,3300,7700,6100,9200,11,15793,0,2,'EG live: Blackmaw Berserker - Maul in combat (2.6 a kill, INFERRED timer)'),
(247237,0,101,0,2,100,0,0,30,120000,120000,11,8269,0,1,'EG live: Blackmaw Berserker - Enrage at 30% health (1.0 a kill, INFERRED timer)');

-- Legashi Summoner (247248)
DELETE FROM `smart_scripts` WHERE `entryorguid`=247248 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=247248 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247248,0,100,0,0,100,0,5500,12900,19200,28800,11,11639,0,5,'EG live: Legashi Summoner - Shadow Word: Pain in combat (0.6 a kill, INFERRED timer)'),
(247248,0,101,0,0,100,0,6900,16000,38400,57600,11,1323802,0,1,'EG live: Legashi Summoner - Fear in combat (0.3 a kill, INFERRED timer)');

-- Felfire Imp (247249)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=247249 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=247249 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247249,0,100,0,0,100,0,4600,10700,9900,14900,11,9053,0,2,'EG live: Felfire Imp - Fireball in combat (1.6 a kill, INFERRED timer)');

-- Imp (247432)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=247432 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=247432 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247432,0,100,0,0,100,0,5100,11900,11300,17000,11,1243229,0,2,'EG live: Imp - Impair in combat (1.5 a kill, INFERRED timer)');

-- Blackmaw Thrall (250023)
DELETE FROM `smart_scripts` WHERE `entryorguid`=250023 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=250023 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(250023,0,100,0,0,100,0,2900,6700,5600,8300,11,11976,0,2,'EG live: Blackmaw Thrall - Strike in combat (2.2 a kill, INFERRED timer)'),
(250023,0,101,0,0,100,0,4300,10000,10600,15800,11,11977,0,2,'EG live: Blackmaw Thrall - Rend in combat (1.2 a kill, INFERRED timer)');

-- Blackmaw Headhunter (250027)
DELETE FROM `smart_scripts` WHERE `entryorguid`=250027 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=250027 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(250027,0,100,0,9,100,0,5,30,2000,3000,11,6660,0,2,'EG live: Blackmaw Headhunter - Shoot at range 5-30 yd (1.7 a kill, INFERRED timer)'),
(250027,0,101,0,9,100,0,5,30,17100,25650,11,1323656,0,2,'EG live: Blackmaw Headhunter - Poisoned Shot at range 5-30 yd (0.9 a kill, INFERRED timer)');

-- Alcaz Chaplain (255262)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255262 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255262 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255262,0,100,0,0,100,0,2200,5000,3500,5200,11,25054,0,2,'EG live: Alcaz Chaplain - Holy Smite in combat (4.6 a kill, INFERRED timer)'),
(255262,0,101,0,14,100,0,1500,40,8000,12000,11,15586,0,7,'EG live: Alcaz Chaplain - Heal heals a hurt friend (0.6 a kill, INFERRED timer)');

-- Slavering Hound (255267)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255267 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255267 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255267,0,100,0,0,100,0,13300,31100,60400,90600,11,3150,0,2,'EG live: Slavering Hound - Rabies in combat (0.4 a kill, INFERRED timer)');

-- Defias Truthfinder (255271)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255271 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255271 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255271,0,100,0,0,100,0,2700,6300,5100,7600,11,17165,0,2,'EG live: Defias Truthfinder - Mind Flay in combat (2.4 a kill, INFERRED timer)'),
(255271,0,101,0,0,100,0,4300,10000,11000,16400,11,14032,0,5,'EG live: Defias Truthfinder - Shadow Word: Pain in combat (1.1 a kill, INFERRED timer)');

-- Defias Mercenary (255276)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255276 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255276 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255276,0,100,0,2,100,0,0,30,120000,120000,11,3019,0,1,'EG live: Defias Mercenary - Enrage at 30% health (1.0 a kill, INFERRED timer)');

-- Defias Bounty Hunter (255309)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255309 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255309 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255309,0,100,0,9,100,0,5,30,2000,3000,11,6660,0,2,'EG live: Defias Bounty Hunter - Shoot at range 5-30 yd (1.9 a kill, INFERRED timer)'),
(255309,0,101,0,9,100,0,5,30,14300,21450,11,1264747,0,2,'EG live: Defias Bounty Hunter - Serpent Sting at range 5-30 yd (1.6 a kill, INFERRED timer)');

-- Legashi Slayer (255347)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255347 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255347 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255347,0,100,0,0,100,0,4000,9300,7900,11800,11,12054,0,2,'EG live: Legashi Slayer - Rend in combat (2.0 a kill, INFERRED timer)'),
(255347,0,101,0,0,100,0,5400,12600,13000,19600,11,15572,0,2,'EG live: Legashi Slayer - Sunder Armor in combat (1.2 a kill, INFERRED timer)');

-- Renegade Conjurer (255364)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255364 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255364 AND `source_type`=0 AND `id` BETWEEN 100 AND 104;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255364,0,100,0,0,100,0,4500,10400,9400,14200,11,14034,0,2,'EG live: Renegade Conjurer - Fireball in combat (1.7 a kill, INFERRED timer)'),
(255364,0,101,0,0,100,0,4700,10900,10200,15300,11,15497,0,2,'EG live: Renegade Conjurer - Frostbolt in combat (1.6 a kill, INFERRED timer)'),
(255364,0,102,0,16,100,0,2602,30,10000,15000,11,2602,0,7,'EG live: Renegade Conjurer - Fire Shield IV buffs a friend without it (0.4 a kill, INFERRED timer)'),
(255364,0,103,0,4,100,0,0,0,0,0,11,12544,0,1,'EG live: Renegade Conjurer - Frost Armor on aggro (long buff) (0.3 a kill, INFERRED timer)'),
(255364,0,104,0,0,100,0,9900,23000,73600,110400,11,17740,0,1,'EG live: Renegade Conjurer - Mana Shield in combat (0.2 a kill, INFERRED timer)');

-- Frozen Servitor (255367)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255367 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255367 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255367,0,100,0,0,100,0,1600,3700,2500,3800,11,9672,0,2,'EG live: Frozen Servitor - Frostbolt in combat (4.7 a kill, INFERRED timer)');

-- Arcane Servitor (255369)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255369 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255369 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255369,0,100,0,0,100,0,1400,3200,2100,3200,11,13901,0,2,'EG live: Arcane Servitor - Arcane Bolt in combat (6.0 a kill, INFERRED timer)');

-- Strashaz Enchantress (255373)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255373 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255373 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255373,0,100,0,0,100,0,3400,7900,7300,10900,11,12737,0,1,'EG live: Strashaz Enchantress - Frostbolt Volley in combat (1.6 a kill, INFERRED timer)'),
(255373,0,101,0,0,100,0,5600,13100,19900,29800,11,13323,0,5,'EG live: Strashaz Enchantress - Polymorph in combat (0.6 a kill, INFERRED timer)');

-- Alcaz Jailer (255377)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255377 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255377 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255377,0,100,0,0,100,0,4200,9900,8000,12000,11,15496,0,2,'EG live: Alcaz Jailer - Cleave in combat (2.4 a kill, INFERRED timer)'),
(255377,0,101,0,0,100,0,6400,15000,15600,23400,11,13730,0,1,'EG live: Alcaz Jailer - Demoralizing Shout in combat (1.2 a kill, INFERRED timer)');

-- Blackmaw Champion (255394)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255394 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255394 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255394,0,100,0,0,100,0,5500,12900,13100,19700,11,1323676,0,2,'EG live: Blackmaw Champion - Slam in combat (1.3 a kill, INFERRED timer)'),
(255394,0,101,0,0,100,0,8500,19900,35000,52600,11,1324618,0,1,'EG live: Blackmaw Champion - Terrifying Roar in combat (0.5 a kill, INFERRED timer)');

-- Strashaz Soldier (255995)
DELETE FROM `smart_scripts` WHERE `entryorguid`=255995 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=255995 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255995,0,100,0,0,100,0,3000,6900,5500,8200,11,15572,0,2,'EG live: Strashaz Soldier - Sunder Armor in combat (2.6 a kill, INFERRED timer)'),
(255995,0,101,0,9,100,0,8,25,26100,39200,11,1270802,0,2,'EG live: Strashaz Soldier - Berserker Charge charge at 8-25 yd (0.5 a kill, INFERRED timer)');

-- Blackmaw Spearfisher (258152)
DELETE FROM `smart_scripts` WHERE `entryorguid`=258152 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=258152 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(258152,0,100,0,0,100,0,4000,9300,9600,14400,11,12024,0,5,'EG live: Blackmaw Spearfisher - Net in combat (1.2 a kill, INFERRED timer)'),
(258152,0,101,0,0,100,0,4800,11200,13700,20600,11,11977,0,2,'EG live: Blackmaw Spearfisher - Rend in combat (0.9 a kill, INFERRED timer)');

-- Depraved Owlbeast (258264)
DELETE FROM `smart_scripts` WHERE `entryorguid`=258264 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=258264 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(258264,0,100,0,0,100,0,2500,5700,4400,6600,11,1323651,0,1,'EG live: Depraved Owlbeast - Moonfire in combat (2.9 a kill, INFERRED timer)'),
(258264,0,101,0,2,100,0,0,30,120000,120000,11,8599,0,1,'EG live: Depraved Owlbeast - Enrage at 30% health (1.0 a kill, INFERRED timer)');

-- Bloated Grizzly (258329)
DELETE FROM `smart_scripts` WHERE `entryorguid`=258329 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=258329 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(258329,0,100,0,6,100,0,0,0,0,0,11,1302497,0,1,'EG live: Bloated Grizzly - Corpse Explosion on death (1.0 a kill, INFERRED timer)'),
(258329,0,101,0,0,100,0,4900,11400,14200,21300,11,1302500,0,2,'EG live: Bloated Grizzly - Ravage in combat (0.8 a kill, INFERRED timer)');

-- Blackmaw Shaman (258508)
DELETE FROM `smart_scripts` WHERE `entryorguid`=258508 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=258508 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(258508,0,100,0,0,100,0,3700,8600,8400,12600,11,15096,0,2,'EG live: Blackmaw Shaman - Flame Shock in combat (1.4 a kill, INFERRED timer)'),
(258508,0,101,0,0,100,0,5200,12200,16800,25200,11,15659,0,2,'EG live: Blackmaw Shaman - Chain Lightning in combat (0.7 a kill, INFERRED timer)');

-- Blackmaw Druid (258516)
DELETE FROM `smart_scripts` WHERE `entryorguid`=258516 AND `source_type`=0 AND `id` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=258516 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(258516,0,100,0,14,100,0,1500,40,8000,12000,11,22373,0,7,'EG live: Blackmaw Druid - Regrowth heals a hurt friend (0.8 a kill, INFERRED timer)');

-- Festering Swarmer (268865)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=268865 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=268865 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(268865,0,100,0,0,100,0,3900,9200,9400,14100,11,1302767,0,2,'EG live: Festering Swarmer - Dark Plague in combat (1.3 a kill, INFERRED timer)');

-- Flesh Maggot (268878)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=268878 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=268878 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(268878,0,100,0,6,100,0,0,0,0,0,11,1302838,0,1,'EG live: Flesh Maggot - Maggot Slime on death (1.0 a kill, INFERRED timer)');

-- Moontouched Wanderer (269104)
DELETE FROM `smart_scripts` WHERE `entryorguid`=269104 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=269104 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(269104,0,100,0,0,100,0,3000,7000,6000,9000,11,15798,0,2,'EG live: Moontouched Wanderer - Moonfire in combat (2.0 a kill, INFERRED timer)'),
(269104,0,101,0,2,100,0,0,30,120000,120000,11,8599,0,1,'EG live: Moontouched Wanderer - Enrage at 30% health (1.0 a kill, INFERRED timer)');

-- Defias Mercenary (271780)
DELETE FROM `smart_scripts` WHERE `entryorguid`=271780 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=271780 AND `source_type`=0 AND `id` BETWEEN 100 AND 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(271780,0,100,0,2,100,0,0,30,120000,120000,11,3019,0,1,'EG live: Defias Mercenary - Enrage at 30% health (1.1 a kill, INFERRED timer)');

-- Alcaz Jailer (271784)
DELETE FROM `smart_scripts` WHERE `entryorguid`=271784 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=271784 AND `source_type`=0 AND `id` BETWEEN 100 AND 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(271784,0,100,0,0,100,0,4400,10300,8700,13000,11,15496,0,2,'EG live: Alcaz Jailer - Cleave in combat (2.1 a kill, INFERRED timer)'),
(271784,0,101,0,0,100,0,6900,16200,18500,27700,11,13730,0,1,'EG live: Alcaz Jailer - Demoralizing Shout in combat (1.0 a kill, INFERRED timer)');
