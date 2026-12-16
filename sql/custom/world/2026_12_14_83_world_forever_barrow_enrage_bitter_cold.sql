-- Barrow Deeps: two live mechanics from the boss guides, with the spells matched in the client data.
-- 1) Khalith the Dreadspinner enrages when Broodweaver Arrax dies (method.gg: "500% attack speed and 50 attack damage";
--    client spell 1303979 Enrage carries exactly those two values, +500 and +50). Arrax tells Khalith on death.
--    Not added: Arrax's Berserk when Khalith dies (no Barrow spell id found; the client Berserk spells are older, generic ones).
-- 2) Chillhowl's Bitter Cold, the stacking tank debuff DBM notes (1302609, 2% damage taken per stack, up to 99): it comes from
--    his passive 1321022, which procs it on each melee hit (client proc data: melee auto attack, 100%, 2 s). Both end with the
--    encounter (AuraInterruptFlags2 EndOfEncounter), so nothing stays on players after a wipe.
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 271308 AND `id` = 12) OR (`entryorguid` = 259902 AND `id` = 12) OR (`entryorguid` = 259867 AND `id` = 3));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(271308,0,12,0,'',6,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,0,'',19,259902,100,0,0,'',0,0,0,0,'Broodweaver Arrax - on death, tell Khalith to enrage'),
(259902,0,12,0,'',38,0,100,0,2,2,0,0,0,'',11,1303979,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Khalith the Dreadspinner - Enrage when Broodweaver Arrax dies (guide)'),
(259867,0,3,0,'',4,0,100,0,0,0,0,0,0,'',11,1321022,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Chillhowl - Bitter Cold passive on pull (melee hits stack Bitter Cold 1302609 on the tank)');
