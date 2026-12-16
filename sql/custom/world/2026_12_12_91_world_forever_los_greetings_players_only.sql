-- Justine Demalier 12481 (Stormwind) sends Melris Malagan into his "Citizen $n, come 'ere" recruiting lines for anyone passing by,
-- NPCs included, so the two call out guards and bots by name (aithien, Discord 2026-12-12). Seer Wiserunner 2984 (Thunder Bluff,
-- "I've been expecting you, $n.") has the same hole. The VMaNGOS EventAI import (comment 'VMaNGOS EventAI ...') turned their
-- line-of-sight event into SMART_EVENT_OOC_LOS without its player-only part (event_param5), which these lines need: they speak to
-- the player who walked up. Safe to run again.
UPDATE `smart_scripts` SET `event_param5`=1 WHERE `source_type`=0 AND `event_type`=10 AND `entryorguid`=12481 AND `id`=0;
UPDATE `smart_scripts` SET `event_param5`=1 WHERE `source_type`=0 AND `event_type`=10 AND `entryorguid`=2984 AND `id`=1;
