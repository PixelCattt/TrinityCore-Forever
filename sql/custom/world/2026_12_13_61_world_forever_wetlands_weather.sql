-- Wetlands (zone 11): rain chances lowered so it rains about half the time, not two thirds.
-- Issue #588.
--
-- 2026_11_24_71 set the Wetlands to 35/25/40/40 (spring/summer/fall/winter) from live captures that showed rain in 11 of 24
-- weather updates. A game_weather chance is not the share of time it rains: it is the chance of rain each time
-- Weather::ReGenerate rolls a new weather (every ChangeWeatherInterval, 10 min). Once rain has started, most rolls only make it
-- heavier or lighter, so it lasts. Running ReGenerate's own logic (with GetWeatherState's 0.27 cut for rain the client shows):
--   chance 15 -> rain about 40 % of the time   20 -> 48 %   25 -> 53 %   35 -> 62 %   40 -> 65 % (spells of about 85 min)
-- so 40 % in fall and winter gave about two thirds of the time. 20 % gives about half the time, the live share; summer
-- stays the driest. Only the chances change. Safe to run again.
UPDATE `game_weather` SET
  `spring_rain_chance` = 20, `summer_rain_chance` = 15, `fall_rain_chance` = 20, `winter_rain_chance` = 20
WHERE `zone` = 11;
