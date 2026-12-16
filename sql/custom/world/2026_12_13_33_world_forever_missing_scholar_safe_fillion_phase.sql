-- WoW Forever: The Missing Scholar (92849, Zephras Isle). wook1334 (Discord 12-14, screenshot): a player stood at the safe
-- Fillion Flamebreeze (253284, the hand-in) with "0/1 Find Fillion Flamebreeze" and nothing happened. That Fillion stood there
-- for everyone, on the path between the clue and the cave, so he looks like the one to find; the one to find is the injured
-- Fillion (253002) in the cave to the north (the quest text says so). Talking to 253002 does give the credit (dev check 12-14).
-- Live: 92849 has QUEST_FLAGS_UPDATE_PHASESHIFT, and the client carry spell 1258429 "Saving Fillion Flamebreeze" gives phase
-- 27610 (SpellEffect aura 261, MiscValueB 27610): the safe Fillion is in phase 27610. Our carry is the follow script of
-- 2026_11_01_45 (no carry aura), so the phase comes from phase_area instead: from "Find Fillion" done until the quest is
-- rewarded and after. When phase 27610 is given (by our phase_area or the carry aura): INFERRED from the spell, not seen live.
-- The injured Fillion is set to always visible so his follow can still see the safe Fillion and end there (it gives the credit).
UPDATE `creature` SET `PhaseId` = 27610 WHERE `guid` = 21101250 AND `id` = 253284;
UPDATE `creature` SET `PhaseUseFlags` = 1 WHERE `guid` = 21101207 AND `id` = 253002;

DELETE FROM `phase_area` WHERE `AreaId` = 16593 AND `PhaseId` = 27610;
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(16593, 27610, 'Zephras Isle - The Missing Scholar: the safe Fillion Flamebreeze (253284)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 26 AND `SourceGroup` = 27610 AND `SourceEntry` = 16593;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,27610,16593,0,0,48,0,465686,0,1,'',0,0,0,'','Phase 27610 - The Missing Scholar: Find Fillion Flamebreeze done'),
(26,27610,16593,0,1,47,0,92849,66,0,'',0,0,0,'','Phase 27610 - The Missing Scholar complete or rewarded');

-- the phase must update the moment "Find Fillion Flamebreeze" is done (quest status changes already update it: quest flag)
DELETE FROM `quest_objectives_completion_effect` WHERE `ObjectiveID` = 465686;
INSERT INTO `quest_objectives_completion_effect` (`ObjectiveID`,`GameEventID`,`SpellID`,`ConversationID`,`UpdatePhaseShift`,`UpdateZoneAuras`) VALUES
(465686, NULL, NULL, NULL, 1, 0);
