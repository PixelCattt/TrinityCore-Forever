-- Winter Revelers (15760) showed no body, only the mug in their hand (EN forum 12-13, TheOlz, Darnassus inn). Each reveler wears a
-- disguise aura (26239-26254, SPELL_AURA_TRANSFORM) that turns it into one of the race revelers 15780-15795, and those took displays
-- 18796-18811/19339/19342, which the 1.60 client does not have (CreatureDisplayInfo 71346), so the transform drew nothing.
-- The client's own reveler set is displays 15744-15759, one per race and sex (CreatureDisplayInfoExtra race/sex checked) and used by
-- nothing in our world: each disguise takes the one of its race and sex. Safe to run again.
UPDATE `creature_template_model` SET `CreatureDisplayID` = CASE `CreatureID`
    WHEN 15780 THEN 15744 -- Human Male
    WHEN 15781 THEN 15745 -- Human Female
    WHEN 15782 THEN 15746 -- Dwarf Male
    WHEN 15783 THEN 15747 -- Dwarf Female
    WHEN 15784 THEN 15748 -- Night Elf Female
    WHEN 15785 THEN 15749 -- Troll Female
    WHEN 15786 THEN 15751 -- Orc Female
    WHEN 15787 THEN 15752 -- Goblin Female
    WHEN 15788 THEN 15753 -- Undead Female
    WHEN 15789 THEN 15754 -- Tauren Female
    WHEN 15790 THEN 15755 -- Undead Male
    WHEN 15791 THEN 15756 -- Orc Male
    WHEN 15792 THEN 15757 -- Troll Male
    WHEN 15793 THEN 15759 -- Tauren Male
    WHEN 15794 THEN 15758 -- Night Elf Male
    WHEN 15795 THEN 15750 -- Goblin Male
    END, `VerifiedBuild` = 0
WHERE `CreatureID` BETWEEN 15780 AND 15795 AND `Idx` = 0;
