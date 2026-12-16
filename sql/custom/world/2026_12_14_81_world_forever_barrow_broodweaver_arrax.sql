-- Barrow Deeps, Khalith the Dreadspinner's encounter (3489): Broodweaver Arrax (271308), the second boss of that fight, from
-- live data. Template: EG Link creature data of client 71346 (data from Efficient Games, https://efficient.games, licensed
-- under CC BY 4.0): display 146609, beast, warrior class, CreatureDifficultyID 355018, flags, health modifier 108 (x 0.9 for
-- the 10 Dec cut = 462963 hp; our vanilla stat path is 3331 per point at 63). Fight: DBM-Raids-Forever (DBM-Vanilla
-- 923191936, facts only): Arrax casts Dreadful Pierce (2 s, tank) 8.9-10.8 s after the pull then 13.3-17.0 s apart, and
-- Ruinous Blight (raid-wide poison) about 18.6 s after the pull (9.7 s after the first Pierce) then 25.4-25.6 s apart.
-- DBM also says Khalith does no damage himself (Fixate / Coiled Gallows only), so his Venom Spit / Spider Web stand-in spells
-- and the Dreadful Pierce r28 gave him go; he keeps his melee.
-- INFERRED: spawn 8 yd south of Khalith (no live position), pulled together with Khalith (both must die, instance script),
-- melee as Khalith's, model size from the same client model (ModelID 2243, Maexxna's display 15928). Fixate / Coiled Gallows
-- are not done (Fixate's auras need a script). Safe to run again.
DELETE FROM `creature_template` WHERE `entry` = 271308;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(271308,0,0,'Broodweaver Arrax',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,71346);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 271308;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(271308,0,0,0,0,0,1,1,1,1,355018,2097260,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71346);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 271308;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(271308,0,146609,1.0,1.0,71346);
DELETE FROM `creature_model_info` WHERE `DisplayID` = 146609;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(146609,16.3714,20.01,0,71346);
DELETE FROM `creature_classic_level` WHERE `entry` = 271308;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (271308,63,63);
DELETE FROM `creature_classic_stats` WHERE `entry` = 271308;
INSERT INTO `creature_classic_stats` (`entry`,`health_multiplier`,`mana_multiplier`,`armor_multiplier`,`damage_multiplier`,`damage_variance`) VALUES
(271308,138.99,1,1,29.95,0.14);
DELETE FROM `creature` WHERE `guid` = 48181030;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181030,271308,3052,0,0,'243,256',0,0,0,-1,0,0,318.58,257.96,599.48,1.571,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71346) /* Broodweaver Arrax, beside Khalith */;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 271308) OR (`entryorguid` = 259902 AND `id` IN (0,1,10,11,20)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(271308,0,0,0,'',0,0,100,0,8900,10800,13300,17000,0,'',11,1292327,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Broodweaver Arrax - Dreadful Pierce on the tank (DBM timers)'),
(271308,0,1,0,'',0,0,100,0,18600,20500,25400,25600,0,'',11,1292328,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Broodweaver Arrax - Ruinous Blight, raid-wide poison (DBM timers)'),
(271308,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,259902,60,0,0,'',0,0,0,0,'Broodweaver Arrax - on aggro, pull Khalith'),
(271308,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Broodweaver Arrax - pulled by Khalith'),
(259902,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,271308,60,0,0,'',0,0,0,0,'Khalith the Dreadspinner - on aggro, pull Broodweaver Arrax'),
(259902,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Khalith the Dreadspinner - pulled by Broodweaver Arrax');
