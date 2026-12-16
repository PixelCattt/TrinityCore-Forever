-- Open-world melee as live Forever: the Deviate elites outside Wailing Caverns (Lushwater Oasis, the Barrens). Safe to run again.
-- Live hits: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creatures (combat logs).
-- Method (same as the dungeon melee kit): scale = (live middle hit / our middle hit) / 0.585, the same ratio for the other
-- level 10-19 open-world elites (6 creatures), so armour and our hit formula cancel out. Only creatures 1.5x+ off.
-- Our rows for these five were normal-mob numbers (half what other level 15-17 elites hit for).

UPDATE `creature_classic_melee` SET `dmg_min`=81,`dmg_max`=104 WHERE `entry`=3631; -- Deviate Stinglash L17: ours 31-40, live hits 41-67 (24 hits), x2.60
UPDATE `creature_classic_melee` SET `dmg_min`=77,`dmg_max`=100 WHERE `entry`=3632; -- Deviate Creeper L16: ours 30-39, live hits 44-60 (38 hits), x2.58
UPDATE `creature_classic_melee` SET `dmg_min`=68,`dmg_max`=90 WHERE `entry`=3633; -- Deviate Slayer L16: ours 31-41, live hits 32-61 (39 hits), x2.21
UPDATE `creature_classic_melee` SET `dmg_min`=77,`dmg_max`=101 WHERE `entry`=3634; -- Deviate Stalker L17: ours 23-30, live hits 38-66 (15 hits), x3.35
UPDATE `creature_classic_melee` SET `dmg_min`=87,`dmg_max`=113 WHERE `entry`=3641; -- Deviate Lurker L17: ours 24-31, live hits 51-66 (14 hits), x3.63
