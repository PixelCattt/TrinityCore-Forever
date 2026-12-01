-- Make White Kitten (Entry 7386, Spawn GUID 20053705) follow Lil Timmy (Entry 8666, Spawn GUID 20045501).
-- The exact creature GUID target avoids attaching the kitten to another creature with entry 8666.
-- Remove the earlier parallel waypoint path if the previous waypoint migration was applied.
DELETE FROM `waypoint_path_node` WHERE `PathId` = 800455011;
DELETE FROM `waypoint_path` WHERE `PathId` = 800455011;

INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`)
VALUES (20053705, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, NULL)
ON DUPLICATE KEY UPDATE `PathId` = 0;

UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `guid` = 20053705 AND `id` = 7386;
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 7386;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 7386 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES (7386, 0, 0, 0, '', 25, 0, 100, 0, 0, 0, 0, 0, 0, '', 29, 1, 0, 0, 0, 0, 0, 0, '', 10, 20045501, 8666, 0, 0, '', 0, 0, 0, 0, 'White Kitten - On Reset - Follow Lil Timmy');
