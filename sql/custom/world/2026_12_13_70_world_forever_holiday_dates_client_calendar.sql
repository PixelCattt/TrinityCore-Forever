-- Holiday dates against the client calendar (Aithien, Discord 12-12, Winter Veil post): Lunar Festival started 01-24 and the
-- Harvest Festival 09-29 from fixed game_event dates, while the in-game calendar (the client's Holidays data) shows 02-02..02-16
-- and 09-11..09-18. Both rows had holidayStage 0, so the server never read the client's dates. Stage 1 makes the server take
-- the start, length and repeat from the same Holidays data the calendar shows (GameEventMgr::SetHolidayEventTime), every year.
-- The fixed dates are moved to the calendar's too, for when the client data has no date (the server then keeps these).
-- Noblegarden (28) already has stage 1 and follows the client data (03-29, two days); only its fallback date is moved.
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2027-02-02 00:00:00' WHERE `eventEntry`=7  AND `holiday`=327; -- Lunar Festival
UPDATE `game_event` SET `holidayStage`=1, `start_time`='2027-09-11 00:00:00' WHERE `eventEntry`=11 AND `holiday`=321; -- Harvest Festival
UPDATE `game_event` SET `start_time`='2027-03-29 00:00:00' WHERE `eventEntry`=28 AND `holiday`=181;                     -- Noblegarden
