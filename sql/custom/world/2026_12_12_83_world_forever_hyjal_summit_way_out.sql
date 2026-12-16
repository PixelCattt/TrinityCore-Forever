-- Hyjal Summit (raid 2981): the way out and .tele HyjalSummitEntrance move next to its own way in (NE Summit of Eternity,
-- trigger 48181904 at 5547.8 -4041.9). The spot is ground checked on dev 12 Dec (TestPlayer .go: 5547.8 -3990 1663.02, map 1,
-- zone 616), 52 yd north of the trigger, outside it. Before this, leaving Hyjal Summit put you by the Barrow Deeps portal on
-- Mount Hyjal. Facing south, towards the way in. Safe to run again.
UPDATE `world_safe_locs` SET `MapID` = 1, `LocX` = 5547.8, `LocY` = -3990.0, `LocZ` = 1663.1, `Facing` = 4.712,
    `Comment` = 'Hyjal Summit (raid) - exit outside, NE Summit of Eternity, north of the way in (ground checked 12 Dec)'
WHERE `ID` = 1104150;
UPDATE `game_tele` SET `position_x` = 5547.8, `position_y` = -3990.0, `position_z` = 1663.1, `orientation` = 4.712, `map` = 1
WHERE `id` = 2363 AND `name` = 'HyjalSummitEntrance';
