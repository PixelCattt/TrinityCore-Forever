-- Mount Hyjal, Summit of Eternity camp (Lenedil Moonwing's flight point, Sebelia's inn, Aili Greenwillow, Tiala Whitemane):
-- ten Cult Closure (93584) targets stood among the camp's own NPCs, one of them 6 yd from the flight master, so players landing
-- or resting there were pulled into fights (open post #77: "enemies all over the camp", screenshot at 72.7,48.8 shows ~10
-- red nameplates inside the camp). These ten came from Wowhead Forever map pins (2026_11_25_41 held quests kit A and
-- 2026_12_01_74 Hyjal quest target spawns). The quest's own hunting spots are north of the camp (live guide hotspots
-- 72.4,40.4 and 71.5,37.8 on UiMap 2482) and the quest text puts the cult "in the lands surrounding the Well"; pins inside a
-- town with an inn and a flight point are the cult's occupation phase, which we do not have, so with the camp NPCs always
-- present the cult must not stand inside it. Removed: every Blackthorne spawn within 25 yd of a camp NPC. 48168105 and
-- 47620118 were also stacked on the same spot. Left: the other 137 Cultists and 111 Adepts around the summit, the Mountain
-- Squallclimbers on the tower path (40+ yd out) and Loren Ravenlock (live record). Safe to run again.
DELETE FROM `creature` WHERE `guid` IN (
47620116,47620118,47620124,47620125,                    -- Blackthorne Adept 264570 (17-23 yd from Aili Greenwillow)
48168098,48168101,48168105,48168108,48168113,48168114); -- Blackthorne Cultist 249551 (6-25 yd from the camp NPCs)
