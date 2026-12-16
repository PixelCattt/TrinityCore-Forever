-- "Speak with ..." objectives that could not be finished (Discord 12-14, Sagiroth: The Debt 95034 never completes).
-- The live client has these as MONSTER objectives (type 0) that the NPC credits when you talk to him; 2026_11_29_50 (Everlake
-- import, from the client's QuestObjective data) added them, but nothing on our side gives that credit: the core's talk credit
-- (Player::TalkedToCreature) only fills TALKTO objectives (type 3).
-- 1. The Debt 95034 (Lumina Windsinger 259620, the Sepulcher): it had two objectives, ours 9400220 (TALKTO, made up for
--    2026_11_05_99, done when you talk) and live 469647 (MONSTER, StorageIndex 3, never done). Live has only 469647 (EG Link
--    71346: one objective). 9400220 goes, its texts and map point move to 469647, and Lumina gives the credit when you talk.
-- 2. The True Masters 4224 (Ragged John 9563): only live 476336 (MONSTER 9563). John's story ends in gossip 2064, whose script
--    marks the quest done (SMART_ACTION_COMPLETE_QUEST), which cannot complete it while 476336 is open. The script now gives
--    John's credit first.
-- (Stormwind Rendezvous 6402, the third one, already gets Squire Rowe's credit from classic_stormwind_rendezvous.cpp.)
-- Safe to run again.

-- 1. The Debt
DELETE FROM `quest_objectives_locale` WHERE `ID`=469647;
INSERT INTO `quest_objectives_locale` (`ID`,`locale`,`QuestId`,`StorageIndex`,`Description`,`VerifiedBuild`)
SELECT 469647, `locale`, `QuestId`, 3, `Description`, `VerifiedBuild` FROM `quest_objectives_locale` WHERE `ID`=9400220;
DELETE FROM `quest_objectives_locale` WHERE `ID`=9400220;
UPDATE `quest_poi` SET `QuestObjectiveID`=469647, `ObjectiveIndex`=3 WHERE `QuestID`=95034 AND `QuestObjectiveID`=9400220;
DELETE FROM `quest_objectives` WHERE `ID`=9400220;

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=259620 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=259620 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(259620, 0, 0, 0, '', 64, 0, 100, 0, 0, 0, 0, 0, 0, '', 33, 259620, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Lumina Windsinger - Gossip hello - Credit Speak with Lumina Windsinger (The Debt 95034)');

-- 2. The True Masters: Ragged John's credit before the script marks the quest done
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000398 AND `source_type`=9 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(950000398, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 33, 9563, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Ragged John - story told - Credit Ragged John''s Story (The True Masters 4224)'),
(950000398, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 152, 4224, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS gossip_scripts 2064');
