-- Classic 1.60 (Forever): Razormaw Needling (98245) has no prerequisite on live; Crimson Crate Delivery (98240) leads into it.
-- 2026_10_26_39 gave 98245 PrevQuestID 98240, taken from the order of Wowhead's series (Crocs of the Sky 98072 -> Crimson
-- Crate Delivery 98240 -> Razormaw Needling 98245). A series is the order the quests run in, not a requirement. So Howin
-- Kindfeather (270637) only offered Razormaw Needling after the whole Menethil chain (484 -> 471 -> 98072 -> 98240).
-- Live (read 13 December 2026):
--  * Wowhead Forever, quest 98245, comments of 8 and 11 October: "Was able to pick this quest up without doing the two quests
--    wowhead shows as prereqs ... at level 21", "I picked this up without any prerequisites as well".
--  * Wowhead Forever, quest 98240: Howin stops offering the crate once his quests are done, as for a breadcrumb.
--  * EG Link (Efficient Games, https://efficient.games, CC BY 4.0, JIVESCORP/eg-link-output-wowf), as in 2026_11_12_14:
--    98240 rewards 98245 as its next quest; no prerequisite for 98245.
--  * The Polestar guide (2026_12_08_70) takes Razormaw Needling at Howin at level 21, with no crate before it.
-- So: 98245 gets no prerequisite (its own minimum level, 21, stays), and 98240 becomes the breadcrumb for 98245.
-- Safe to run again.
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 98245 AND `PrevQuestID` = 98240;
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId` = 98245 WHERE `ID` = 98240;
