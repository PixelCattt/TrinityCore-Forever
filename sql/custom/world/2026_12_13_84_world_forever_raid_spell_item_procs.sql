-- WoW Forever raid caster items, from live 71346 logs read by wowsims/forever (MIT, commit b493565a7; rates and versus bonuses only).
--  Soulrip Staff 278229 (aura 1307315 -> Soulrip 1307288, Shadow damage + mana drain): the client gives the proc 100% on every harmful
--  spell with a 1 s cooldown, so it fired far too often. Now 2.1 a minute, priced on the cast time of the spell that landed (at least
--  1.5 s; Aura::CalcProcChance), on harmful spells that land.
--  Prism of Duality 278304 (aura 1308128, a dummy that fired nothing): classic_spell_item_prism_of_duality fires Nature 1308131 or
--  Arcane 1308132 at the target, 2.8 a minute, only on harmful spells that deal damage.
--  "Times as much damage" against a creature type, a dummy effect nothing read: Soulrip and Rotcleaver 1306622 against Undead, Light in
--  the Dark 1307940 against Undead and Demons, Skyshatter 1307696 against Dragonkin (classic_spell_item_versus_bonus).
-- ProcFlags 0 and Cooldown 0 keep the client's flags and cooldown. Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` IN (1307315,1308128);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1307315, 0, 0, 0, 0, 0, 0, 0, 0, 5, 2, 0, 0, 0, 2.1, 0, 0, 0),
(1308128, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 0, 2.8, 0, 0, 0);
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_item_prism_of_duality';
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_item_versus_bonus' AND `spell_id` IN (1307288,1306622,1307940,1307696);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1308128,'classic_spell_item_prism_of_duality'),
(1307288,'classic_spell_item_versus_bonus'),
(1306622,'classic_spell_item_versus_bonus'),
(1307940,'classic_spell_item_versus_bonus'),
(1307696,'classic_spell_item_versus_bonus');
