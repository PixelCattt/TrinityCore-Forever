-- Barrow Deeps scripted mechanics (patch r35, needs the worldserver build with the same commit).
-- 1) Chillhowl's Stalagmite Upheaval (1302987, classic_spell_chillhowl_stalagmite_upheaval + mark 1310274): one player is
--    marked and a stalagmite hits their spot (5 yd) when the mark runs out. Live combat logs (EG Link data of client 71346,
--    data from Efficient Games, https://efficient.games, licensed under CC BY 4.0) show 46 casts in 2 pulls of about 4 min
--    (5 Frigid Squalls each, DBM 50.5-51.1 s apart): INFERRED timer, first 6-8 s, then every 9-12 s.
-- 2) Khalith the Dreadspinner gets the C++ script classic_boss_khalith_dreadspinner (Fixate, Coiled Gallows, no melee, Enrage
--    when Arrax dies, from DBM-Raids-Forever facts and the client spell data); his SmartAI rows go (the r33 pull bond and the
--    r34 enrage row are now in the script; Arrax keeps its SmartAI and still tells him with data 1 / data 2).
-- 3) The Coiled Gallows web 264331 the raid kills to free the player (client spell 1292099 summons it; its death casts
--    1292326, which frees the player). INFERRED, no live data: name from the spell, Web Wrap's cocoon display 16213, level 63,
--    about 33k health (10 points on the 3331 per point warrior path), passive and rooted. 264341 (the second linked summon of
--    the web spell, 1292119) gets an invisible, unselectable template so the summon does not fail.
-- Not done: Binding Webs (1310530) is a ground area we have no data for; Fixate's 1 s cast and 20 s channel and Gallows' 4 s
-- come from the client spells. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 259867 AND `id` = 4) OR `entryorguid` IN (259902,264331,264341));
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_khalith_dreadspinner' WHERE `entry` = 259902;
DELETE FROM `creature_template` WHERE `entry` IN (264331,264341);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(264331,0,0,'Coiled Gallows',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,0,0,0,0,10,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,0),
(264341,0,0,'Coiled Gallows',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554434,0,0,0,0,10,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (264331,264341);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(264331,0,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(264341,0,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (264331,264341);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(264331,0,16213,1.0,1.0,0),
(264341,0,11686,1.0,1.0,0);
DELETE FROM `creature_classic_level` WHERE `entry` IN (264331,264341);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (264331,63,63),(264341,63,63);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (264331,264341);
INSERT INTO `creature_classic_stats` (`entry`,`health_multiplier`,`mana_multiplier`,`armor_multiplier`,`damage_multiplier`,`damage_variance`) VALUES
(264331,10,1,1,0,0),
(264341,1,1,1,0,0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259867,0,4,0,'',0,0,100,0,6000,8000,9000,12000,0,'',11,1302987,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Chillhowl - Stalagmite Upheaval (EG: 23 casts per pull; timer INFERRED)'),
(264331,0,0,0,'',37,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Coiled Gallows web - passive'),
(264331,0,1,0,'',37,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Coiled Gallows web - rooted'),
(264331,0,2,0,'',6,0,100,0,0,0,0,0,0,'',11,1292326,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Coiled Gallows web - on death free the player (1292326 removes 1292098 from the summoner)'),
(264341,0,0,0,'',37,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Coiled Gallows (second linked summon) - passive');
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1302987,1310274,1292098);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1302987,'classic_spell_chillhowl_stalagmite_upheaval'),
(1310274,'classic_aura_chillhowl_stalagmite_upheaval_mark'),
(1292098,'classic_aura_khalith_coiled_gallows_web');
