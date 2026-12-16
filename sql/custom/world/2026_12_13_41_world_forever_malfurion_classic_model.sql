-- Malfurion Stormrage 15362 (Waking Legends 8447 in Moonglade, the Sunken Temple scepter chain): his only model row was the
-- retail display 35096, which the Classic 1.60 client does not have (not in CreatureDisplayInfo 70532). The server drops a
-- model it cannot find at startup ("non-existing CreatureDisplayID"), so he was summoned with the invisible model: at the lake
-- Remulos threw the object and talked to nobody (ysy0312, Discord bug forum 'Mount Hyjal', 12-08). Wowhead Forever and Classic
-- (npc=15362, read 2026-12-12) show display 15399, which the client has and creature_model_info already lists. Running it again
-- changes nothing.
DELETE FROM `creature_template_model` WHERE `CreatureID` = 15362;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(15362, 0, 15399, 1, 1, 0);
