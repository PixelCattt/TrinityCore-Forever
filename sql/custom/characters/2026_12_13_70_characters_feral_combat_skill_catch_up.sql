-- Classic 1.60: the druid's Feral Combat skill 3014 never rose before (cat/bear attacks trained nothing), so every druid still has
-- it at its starting value. From now on it rises in forms like a weapon skill and cat/bear attacks use it in the combat table (as
-- the level maximum did before). Existing druids could not train it, so each existing row is raised to its saved maximum once:
-- their feral hit chance stays what it was before the update. New druids train it as on live.
-- Safe to run again (only rows below their maximum change).
UPDATE `character_skills` `cs`
JOIN `characters` `c` ON `c`.`guid` = `cs`.`guid`
SET `cs`.`value` = `cs`.`max`
WHERE `cs`.`skill` = 3014 AND `c`.`class` = 11 AND `cs`.`value` < `cs`.`max`;
