-- Restore the Scourge Invasion event-17 spawn gating that was only partially applied.
-- 2026_11_17_41 maps creature 29000213-29000443 and gameobject 35170182-35170237 to event 17.
-- Only part of that range was gated on live, leaving Skeletal Soldiers and the purple Circle
-- objects visible while the event was off. INSERT IGNORE keeps whichever rows are already present.

INSERT IGNORE INTO `game_event_creature` (`eventEntry`, `guid`)
SELECT 17, c.`guid`
FROM `creature` c
WHERE c.`guid` BETWEEN 29000213 AND 29000443;

INSERT IGNORE INTO `game_event_gameobject` (`eventEntry`, `guid`)
SELECT 17, g.`guid`
FROM `gameobject` g
WHERE g.`guid` BETWEEN 35170182 AND 35170237;
