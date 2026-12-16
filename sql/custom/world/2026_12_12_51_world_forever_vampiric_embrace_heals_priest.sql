-- Vampiric Embrace heal 15290 never healed the priest: the retail base data carries a spell condition (type 13, effect 0,
-- "target is not the caster") because retail Vampiric Embrace heals the priest with a second effect. In this client 15290 has one
-- effect that heals the whole party, the priest included (tooltip: "You receive 100% increased healing on yourself from this
-- effect"), and a priest alone was left with no target at all. Drop the condition.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=15290 AND `SourceId`=0
 AND `ConditionTypeOrReference`=33 AND `NegativeCondition`=1;
