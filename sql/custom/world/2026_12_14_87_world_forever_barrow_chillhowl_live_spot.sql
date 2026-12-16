-- Barrow Deeps: Chillhowl (259867) to his live fight spot.
-- Our spawn at 1041.1,577.9 was a placeholder pick and sat 25 yd from the
-- Fel Pollutants (271408), so every pull brought them along.
-- Live combat positions (EG Link 71346) put the Chillhowl fight at 808.14,236.16
-- in the frost caves, next to the Deepscar Yetis / Frost Elementals.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0.
-- z = navmesh ground at that spot (595.6). Facing is unknown, kept at 0.
UPDATE `creature` SET `position_x`=808.14, `position_y`=236.16, `position_z`=595.7, `orientation`=0
WHERE `guid`=48181016 AND `id`=259867;
