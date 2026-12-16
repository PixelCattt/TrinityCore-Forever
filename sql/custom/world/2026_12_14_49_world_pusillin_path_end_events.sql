-- Pusillin (14354), Dire Maul East: his gossip comes back at the end of each run (pusillin-1214 r3/r4, row 820).
-- The three "path ended" events (ids 17, 19, 21 from 2026_12_14_41) had event_param1 0. For WAYPOINT_ENDED that is the node id to
-- match, not "any node" (any is 4294967295, SmartScript::ProcessEvent), so they never fired: Pusillin ended his run with only the
-- quest giver flag the escort start had saved (no gossip flag), and he did not wander. A talk still opened his next menu through
-- the quest giver hello, but choosing its option was refused (the select needs the gossip flag), so the chase stopped at leg 2.
-- Safe to run again.

UPDATE `smart_scripts` SET `event_param1`=4294967295 WHERE `entryorguid`=14354 AND `source_type`=0 AND `id` IN (17,19,21) AND `event_type`=58;
