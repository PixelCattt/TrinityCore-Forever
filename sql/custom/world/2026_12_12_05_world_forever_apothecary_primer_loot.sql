-- Apothecary Society Primer (object 405879, the Brill apothecary bookshelf; Discord 12-13 deadcorpseeater: "the library book can't
-- be picked up"): its loot 119251 gave The Apothecary's Metaphysical Primer 208185 only 3.571% of the time, so nearly every click
-- opened an empty book. Wowhead Forever (read 2026-12-13): 2848 of 2848 loots held the primer, nothing else. 208185 is what quest
-- 79095 asks for before it can be taken (conditions type 19). Safe to run again.
UPDATE `gameobject_loot_template` SET `Chance` = 100, `Comment` = 'Wowhead Forever 2848/2848 (2026-12-13)' WHERE `Entry` = 119251 AND `Item` = 208185;
