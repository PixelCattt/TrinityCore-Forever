-- WoW Forever: NPC factions from Karrz's live captures of 12 and 13 December 2026 (client 1.60.1.71346).
-- Every value is what the live server sent in the creature's update fields, the same on every sighting.
-- Wendigos: 51-154 sightings each over two captures. Uthek the Wise / Warug: the Gelkis (132) and Magram (133) centaur
-- clan templates, so their reaction follows the player's clan reputation as in classic.
-- Left out on purpose: Kirin Tor 3562/3576 NPCs in Dalaran, escort NPCs (Prospector Remtravel, Shay Leafrunner), and
-- Guards Kahil/Lana/Narrisha (live sent 151 here but 1621/1622 in the 4 Dec capture). Safe to run again.

UPDATE `creature_template` SET `faction`=24 WHERE `entry`=271486; -- Wendigo Shaman (was 37)
UPDATE `creature_template` SET `faction`=24 WHERE `entry`=271530; -- Elder Wendigo (was 37)
UPDATE `creature_template` SET `faction`=24 WHERE `entry`=271587; -- Frosthowl (was 37)
UPDATE `creature_template` SET `faction`=132 WHERE `entry`=5397; -- Uthek the Wise (was 35)
UPDATE `creature_template` SET `faction`=133 WHERE `entry`=5398; -- Warug (was 35)
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=6626; -- "Plucky" Johnson (was 189)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=253066; -- Umarak (was 35)
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=260419; -- Slugjaw (was 474)
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=260857; -- Tazzik (was 7)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=252364; -- Pancakes (was 7)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=252536; -- Lulu (was 7)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=252537; -- Misifus (was 7)
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=256317; -- Animated Broom (was 3562)
UPDATE `creature_template` SET `faction`=3585 WHERE `entry`=272054; -- Avatar of Saeyleenan (was 35)
UPDATE `creature_template` SET `faction`=189 WHERE `entry`=272392; -- Giant Moonstrider (was 16)
UPDATE `creature_template` SET `faction`=474 WHERE `entry`=29534; -- "Baroness" Llana (was 35)
UPDATE `creature_template` SET `faction`=474 WHERE `entry`=29568; -- "Techs" Rickard Rustbolt (was 35)
UPDATE `creature_template` SET `faction`=120 WHERE `entry`=30885; -- Blazik Fireclaw (was 35)
UPDATE `creature_template` SET `faction`=120 WHERE `entry`=32330; -- Minzi the Minx (was 35)
UPDATE `creature_template` SET `faction`=120 WHERE `entry`=32333; -- "Dapper" Danik Blackshaft (was 35)
UPDATE `creature_template` SET `faction`=120 WHERE `entry`=32334; -- Nixi Fireclaw (was 35)
UPDATE `creature_template` SET `faction`=126 WHERE `entry`=32746; -- Geffon the Unruly (was 35)
