-- Well of Sorrow Berserk (world 2026_12_13_86, id 21) fires once at 240 s: mark it not repeatable (event flag 1) so SmartAI
-- does not log "Missing Repeat flag".
UPDATE `smart_scripts` SET `event_flags` = `event_flags` | 1 WHERE `source_type` = 0 AND `entryorguid` = 259866 AND `id` = 21;
