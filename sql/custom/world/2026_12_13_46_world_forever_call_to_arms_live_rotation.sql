-- Calls to Arms on the live 1.60.1 rotation. The client's holiday data has three looping Calls to Arms, each 168 hours on and
-- 336 hours off, a week apart: 1840 Darkspear Islands (from 2026-04-21 08:00, event 122 in 2026_12_13_45), 1841 Arathi Basin
-- (from 2026-04-28 08:00) and 1842 Warsong Gulch (from 2026-05-05 08:00). The old holidays 283 (Alterac Valley), 284 (Warsong
-- Gulch) and 285 (Arathi Basin) only carry fixed dates, the last ones in December 2025, and none for 2026: live has no Alterac
-- Valley Call to Arms any more (the live captures of the Darkspear week show no Stormpike Emissaries).
-- Our events 18/19/20 still ran the 2020 rotation (every 21 days for 6240 minutes), so Alterac Valley ran in the Darkspear week
-- and Warsong Gulch/Arathi Basin were a week off. Event 18 ends after the last client date (2025-12-19 + 100 hours); 19 and
-- 20 move to 1842 and 1841, whose dates and lengths GameEventMgr takes from Holidays.db2 (the rows hold the same numbers).
-- Event 121 ("any Call to Arms", 2026_12_10_58) only served the step-aside rows that 2026_12_13_45 replaced, so it goes.
-- Safe to run more than once.
UPDATE `game_event` SET `end_time` = '2025-12-23 04:00:00' WHERE `eventEntry` = 18;
UPDATE `game_event` SET `start_time` = '2026-05-05 08:00:00', `end_time` = '2037-12-31 23:59:59', `occurence` = 30240, `length` = 10080,
    `holiday` = 1842, `holidayStage` = 1, `description` = 'Call to Arms: Warsong Gulch' WHERE `eventEntry` = 19;
UPDATE `game_event` SET `start_time` = '2026-04-28 08:00:00', `end_time` = '2037-12-31 23:59:59', `occurence` = 30240, `length` = 10080,
    `holiday` = 1841, `holidayStage` = 1, `description` = 'Call to Arms: Arathi Basin' WHERE `eventEntry` = 20;
DELETE FROM `game_event_creature` WHERE `eventEntry` IN (121,-121);
DELETE FROM `game_event_gameobject` WHERE `eventEntry` IN (121,-121);
DELETE FROM `game_event` WHERE `eventEntry` = 121;
