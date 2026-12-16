-- Gharalis the Abyssal 250075: Reeking Miasma never went off on dev (r14 run 12 Dec: no cast in 30 s; DBM has it at 14.0-15.7 s).
-- The spell has an aura effect with no target of its own (effect 2, scale), so it needs a unit target; cast at himself it was
-- refused. Now cast at his victim; the spell still picks its 3 players round him. Safe to run again.
UPDATE `smart_scripts` SET `target_type` = 2,
    `comment` = 'Gharalis the Abyssal - Reeking Miasma on 3 players, cast at victim (DBM timers)'
WHERE `source_type` = 0 AND `entryorguid` = 250075 AND `id` = 22;
