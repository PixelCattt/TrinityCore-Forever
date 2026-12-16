-- Pusillin (14354), Dire Maul East: he must RUN his three chase paths (follow-up to 2026_12_14_41).
-- The chase script sets him to run, but TC's waypoint movement takes walk or run from the path row, and the three VMaNGOS paths
-- came in as MoveType 0 (walk). So he walked: about 130 s for the first leg instead of about 40 s, and while he walked he had no
-- gossip flag (it comes back at the end of each path), so a player who caught up found him silent ("did not answer").
-- VMaNGOS runs him on these paths (its gossip scripts set run before each start). Only Pusillin uses paths 820004000-820004020.
-- Safe to run again.

UPDATE `waypoint_path` SET `MoveType`=1 WHERE `PathId` IN (820004000,820004010,820004020);
