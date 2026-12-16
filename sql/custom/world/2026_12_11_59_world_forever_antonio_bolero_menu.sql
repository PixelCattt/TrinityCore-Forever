-- WoW Forever: Antonio Bolero 258568 (Tailoring Recipes, Stormwind) uses the shared Stormwind shop menu 686 on live
-- (greeting text 1236, "browse your goods" option), not our own copy 2998021 with the plain stock text 68.
-- Source: Karrz's live capture dump_1.60.1.71346_2026-12-12_18-25-54.pkt (SMSG_GOSSIP_MESSAGE, menu 686 with 1 option).
-- Menu 2998021 itself is left in place (nothing else uses it). Safe to run again.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=258568;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (258568,686,71346);
