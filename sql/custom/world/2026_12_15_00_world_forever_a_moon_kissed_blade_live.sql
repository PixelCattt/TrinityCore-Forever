-- A Moon-Kissed Blade 95036 (Forsaken paladin chain, GitHub Karrz-playerbots-wow-forever #54 by Dumbledoofer; a full SQL fix
-- was posted there by COLawrence, thanks): the quest is in the game since 0.1.41 (2026_11_29_07 + _11, 2026_12_12_11), but three
-- parts still differed from live. Checked against live WoW Forever data from Efficient Games EG Link (https://efficient.games,
-- CC BY 4.0, github.com/JIVESCORP/eg-link-output-wowf: quests.enUS of build 71346, texts.enUS and turn_ins of build 70938):
-- 1. Experience: live RewardXPDifficulty 3 with multiplier 1.75 (a live hand-in at level 28 paid 1750 XP); ours had 5 and 1.0.
-- 2. Objectives: the live objective ids and storage slots (lumber 0, Kor gem 1, ingot 2, Trevan's notes 3), and the notes line
--    reads "Collect the note from Trevan". Ours had made-up ids 9503601-04 in slots 0-3 and no text.
-- 3. Trevan Rol's progress and reward texts as live (ours had none).
-- Kept as they were (already live): giver Lumina Windsinger 259620, ender Trevan Rol 248840, level 25 / needs 20, dungeon quest
-- (QuestInfoID 81), +100 Undercity and +100 faction 2787 (as the live hand-in), the notes from Trevan's gossip (spell 1280553),
-- and the ingot on the table by Arugal in Shadowfang Keep. Safe to run again.
UPDATE `quest_template` SET `RewardXPDifficulty`=3, `RewardXPMultiplier`=1.75 WHERE `ID`=95036;

DELETE FROM `quest_objectives` WHERE `QuestID`=95036;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,
    `ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(469963,95036,1,0,3,267454,1,0,0,0,0,0,1,'Collect the note from Trevan',71346),
(469649,95036,1,1,0,6994,1,0,0,0,0,0,1,'',71346),
(469651,95036,1,2,2,267361,1,0,0,0,0,0,1,'',71346),
(469668,95036,1,3,1,272448,1,0,0,0,0,0,1,'',71346);

DELETE FROM `quest_request_items` WHERE `ID`=95036;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES
(95036,0,0,0,0,'Trust in the light to guide your blade. However, the light needs a good blade to guide.',70938);

DELETE FROM `quest_offer_reward` WHERE `ID`=95036;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(95036,0,0,0,0,0,0,0,0,'Now that we''ve got the materials we need, we just need a smith to craft the blade for us. I think I know just such a smith.',70938);
