-- Feast of Winter Veil (game_event 2) starts on 15 December, as the in-game calendar and live show.
-- 2026_12_08_26 moved the start to 1 December and stretched the length so the end stayed the same.
-- Move the start to 15 December and shorten the length by the same amount, so the end does not change.
UPDATE `game_event`
   SET `length` = `length` - TIMESTAMPDIFF(MINUTE, `start_time`, '2026-12-15 00:00:00'),
       `start_time` = '2026-12-15 00:00:00'
 WHERE `eventEntry` = 2 AND `start_time` = '2026-12-01 00:00:00';
