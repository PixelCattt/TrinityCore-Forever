/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */


#include "tc_catch2.h"

#include "../../src/modules/LazyKey/LazyKeyRules.h"

using namespace LazyKey;
using namespace LazyKey::Id;

namespace
{
// A level 60 rogue of one Wowhead Forever build: the baseline spells plus that build's talents, all ready; in combat with a fresh
// trash target in melee, full energy, no combo points.
Input RogueWith(std::initializer_list<uint32_t> talents, std::array<int, 3> points)
{
    Input in;
    in.cls = kRogue;
    in.known = { SinisterStrike, Eviscerate, SliceAndDice, Backstab, Kick, Evasion, CheapShot, Garrote, Rupture, Shank };
    in.known.insert(in.known.end(), talents.begin(), talents.end());
    in.ready = in.known;
    in.points = points;
    in.tree = int(std::max_element(points.begin(), points.end()) - points.begin()) + 1;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_on_me = true;
    in.target_attacking = true;
    return in;
}

Input Assassination() { return RogueWith({ Mutilate, Venom, ColdBlood, PuncturingWounds, Opportunity, FlawlessExecution }, { 31, 19, 1 }); }
Input CombatSword() { return RogueWith({ ColdBlood, AdrenalineRush, BladeFlurry, FlashOfSteel, FlawlessExecution }, { 16, 35, 0 }); }
Input CombatDagger() { return RogueWith({ PuncturingWounds, AdrenalineRush, BladeFlurry, FlashOfSteel, FlawlessExecution, Opportunity }, { 13, 33, 5 }); }
Input CombatVenom() { return RogueWith({ Venom, ColdBlood, BladeFlurry, FlashOfSteel, FlawlessExecution }, { 21, 30, 0 }); }
Input DeepSub() { return RogueWith({ Premeditation, Preparation, Hemorrhage, BootKnife, GhostlyStrike, Opportunity, DeathMark }, { 12, 8, 31 }); }
Input HemoSealFate() { return RogueWith({ Venom, ColdBlood, Premeditation, Hemorrhage, GhostlyStrike, Opportunity }, { 28, 2, 21 }); }

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
void SelfFor(Input& in, uint32_t id, int ms) { in.on_self.push_back(id); in.self_auras.push_back({ id, 1, ms }); }
void TargetFor(Input& in, uint32_t id, int ms) { in.on_target.push_back(id); in.target_auras.push_back({ id, 1, ms }); }
}

TEST_CASE("LazyKey rogue: each Wowhead Forever build is told by its talents, hybrids included", "[LazyKey]")
{
    CHECK(RogueBuildOf(Assassination()) == RogueBuild::Assassination);
    CHECK(RogueBuildOf(CombatSword()) == RogueBuild::CombatSword);
    CHECK(RogueBuildOf(CombatDagger()) == RogueBuild::CombatDagger);
    CHECK(RogueBuildOf(CombatVenom()) == RogueBuild::CombatVenom);
    CHECK(RogueBuildOf(DeepSub()) == RogueBuild::DeepSub);
    // Hemo Seal Fate has more Assassination points than Subtlety ones: its Hemorrhage, not the tree, picks it.
    CHECK(HemoSealFate().tree == 1);
    CHECK(RogueBuildOf(HemoSealFate()) == RogueBuild::HemoSealFate);
    // PvP 16/14/21 (Cold Blood, Preparation, Puncturing Wounds, Opportunity) plays the dagger list; the Mutilate PvP 31/8/12 Assassination.
    CHECK(RogueBuildOf(RogueWith({ ColdBlood, PuncturingWounds, Premeditation, Preparation, Opportunity }, { 16, 14, 21 })) == RogueBuild::CombatDagger);
    CHECK(RogueBuildOf(RogueWith({ Mutilate, Venom, ColdBlood, PuncturingWounds, Premeditation, Opportunity }, { 31, 8, 12 })) == RogueBuild::Assassination);
    // Levelling, no marker yet: the tree with the most points.
    CHECK(RogueBuildOf(RogueWith({}, { 10, 0, 0 })) == RogueBuild::Assassination);
    CHECK(RogueBuildOf(RogueWith({}, { 0, 10, 0 })) == RogueBuild::CombatSword);
    CHECK(RogueBuildOf(RogueWith({}, { 0, 0, 10 })) == RogueBuild::DeepSub);
    CHECK(RogueBuildOf(RogueWith({ Hemorrhage }, { 2, 0, 15 })) == RogueBuild::DeepSub);
}

TEST_CASE("LazyKey rogue: no target, out of melee, interrupt and Evasion", "[LazyKey]")
{
    Input in = CombatSword();
    in.has_target = false;
    CHECK(Pick(in).spell == 0);
    in = CombatSword();
    in.target_in_melee = false;
    CHECK(Pick(in).spell == 0);
    in = DeepSub();
    in.target_casting = true;
    CHECK(Pick(in).spell == Kick);
    in.target_casting = false;
    in.hp_pct = 30;
    CHECK(Pick(in).spell == Evasion);
    CHECK(OffGlobalCooldown(Evasion));
}

TEST_CASE("LazyKey rogue: Assassination opens with Garrote or Mutilate", "[LazyKey]")
{
    Input in = Assassination();
    in.in_combat = false;
    in.stealthed = true;
    in.target_behind = true;
    CHECK(Pick(in).spell == Garrote);
    in.target_behind = false;
    CHECK(Pick(in).spell == Mutilate);
    in.target_player = true;
    CHECK(Pick(in).spell == CheapShot);                // a player: the stun opener
}

TEST_CASE("LazyKey rogue: Assassination priority: Slice and Dice, Shank, Cold Blood, Eviscerate from 3, Mutilate", "[LazyKey]")
{
    Input in = Assassination();
    CHECK(Pick(in).spell == Mutilate);                 // full energy: Shank would waste its energy
    in.energy = 70;
    CHECK(Pick(in).spell == Shank);                    // Shank over Mutilate
    in.combo = 1;
    CHECK(Pick(in).spell == SliceAndDice);             // Slice and Dice at one point, over Shank
    SelfFor(in, SliceAndDice, 15000);
    Drop(in.ready, Shank);
    in.combo = 3;
    CHECK(Pick(in).spell == Eviscerate);               // 3 points with Slice and Dice safe (Relentless Strikes)
    in.self_auras.back().left_ms = 4000;
    CHECK(Pick(in).spell == Mutilate);                 // Slice and Dice soon due: keep the points for it
    in.self_auras.back().left_ms = 15000;
    in.combo = 5;
    CHECK(Pick(in).spell == Eviscerate);               // trash: no Cold Blood
    in.target_boss = true;
    CHECK(Pick(in).spell == ColdBlood);                // a boss: Cold Blood on the 5-point Eviscerate
    CHECK(OffGlobalCooldown(ColdBlood));
    in.energy = 15;
    CHECK(Pick(in).spell == 0);                        // 5 points: pool for Eviscerate (20 with Flawless Execution), never build on
}

TEST_CASE("LazyKey rogue: Assassination never Sinister Strikes once it has Mutilate; levelling it does", "[LazyKey]")
{
    Input in = Assassination();
    in.energy = 50;
    Drop(in.ready, Shank);
    CHECK(Pick(in).spell == 0);                        // pooling for Mutilate
    Input lev = RogueWith({ ColdBlood }, { 21, 0, 0 });
    CHECK(Pick(lev).spell == SinisterStrike);
    // A short trash fight: no Slice and Dice, Eviscerate at 3 on a dying target.
    in = Assassination();
    in.target_hp_pct = 15;
    in.combo = 3;
    CHECK(Pick(in).spell == Eviscerate);
}

TEST_CASE("LazyKey rogue: Combat Sinister Strike: Blade Flurry and Adrenaline Rush on bosses or two targets, Eviscerate at 5", "[LazyKey]")
{
    Input in = CombatSword();
    CHECK(Pick(in).spell == SinisterStrike);           // trash, one target: no cooldowns
    in.enemies_near_target = 2;
    CHECK(Pick(in).spell == BladeFlurry);              // cleave
    in = CombatSword();
    in.target_boss = true;
    CHECK(Pick(in).spell == BladeFlurry);              // attack speed on a boss
    SelfFor(in, BladeFlurry, 15000);
    Drop(in.ready, BladeFlurry);
    CHECK(Pick(in).spell == AdrenalineRush);           // paired with Blade Flurry
    Drop(in.ready, AdrenalineRush);
    in.combo = 4;
    SelfFor(in, SliceAndDice, 15000);
    in.target_behind = true;
    CHECK(Pick(in).spell == SinisterStrike);           // 4 points: build to 5; never Backstab in this build
    in.combo = 5;
    CHECK(Pick(in).spell == ColdBlood);
    Drop(in.ready, ColdBlood);
    CHECK(Pick(in).spell == Eviscerate);
    in.energy = 50;
    in.combo = 0;
    CHECK(Pick(in).spell == Shank);                    // Shank under the cap (60 with Flash of Steel)
}

TEST_CASE("LazyKey rogue: Combat Backstab builds with Backstab from behind and spends from 4", "[LazyKey]")
{
    Input in = CombatDagger();
    in.target_behind = true;
    CHECK(Pick(in).spell == Backstab);
    in.target_behind = false;
    CHECK(Pick(in).spell == SinisterStrike);
    SelfFor(in, SliceAndDice, 15000);
    in.combo = 4;
    in.target_boss = true;
    Drop(in.ready, BladeFlurry);
    Drop(in.ready, AdrenalineRush);
    CHECK(Pick(in).spell == Eviscerate);               // no Cold Blood in this build
}

TEST_CASE("LazyKey rogue: Combat Venom has no Adrenaline Rush and Shanks for the poison window", "[LazyKey]")
{
    Input in = CombatVenom();
    in.target_boss = true;
    CHECK(Pick(in).spell == BladeFlurry);
    Drop(in.ready, BladeFlurry);
    in.energy = 60;
    CHECK(Pick(in).spell == Shank);
    Drop(in.ready, Shank);
    CHECK(Pick(in).spell == SinisterStrike);
}

TEST_CASE("LazyKey rogue: Deep Sub never uses Slice and Dice; Garrote through Ghostly Strike, Death Mark over Rupture", "[LazyKey]")
{
    Input in = DeepSub();
    in.in_combat = false;
    in.stealthed = true;
    CHECK(Pick(in).spell == Premeditation);            // before the pull
    CHECK(OffGlobalCooldown(Premeditation));
    Drop(in.ready, Premeditation);
    in.target_behind = true;
    CHECK(Pick(in).spell == Garrote);

    in = DeepSub();
    CHECK(Pick(in).spell == GhostlyStrike);            // Garrote missing: Ghostly Strike lets it go out of stealth
    SelfFor(in, GhostlyGarrote, 6000);
    in.target_behind = true;
    CHECK(Pick(in).spell == Garrote);
    TargetFor(in, Garrote, 18000);
    in.on_self.clear();
    in.self_auras.clear();
    in.combo = 2;
    in.energy = 90;
    CHECK(Pick(in).spell == Hemorrhage);               // 2 points, no Slice and Dice ever
    in.combo = 4;
    CHECK(Pick(in).spell == DeathMark);
    Drop(in.ready, DeathMark);
    in.cd_left.push_back({ DeathMark, 8000 });
    CHECK(Pick(in).spell == Rupture);
    TargetFor(in, Rupture, 16000);
    in.combo = 3;
    in.energy = 50;
    CHECK(Pick(in).spell == Shank);                    // Boot Knife: +2 points
    Drop(in.ready, Shank);
    in.combo = 5;
    CHECK(Pick(in).spell == Eviscerate);               // 5 points, both up, Death Mark far off: do not waste points
    in.cd_left.back().second = 1000;
    CHECK(Pick(in).spell == 0);                        // Death Mark back in a moment: hold
}

TEST_CASE("LazyKey rogue: Deep Sub levelling plays the same list", "[LazyKey]")
{
    Input in = RogueWith({ Premeditation }, { 0, 0, 11 });
    CHECK(Pick(in).spell == SinisterStrike);           // no Hemorrhage yet
    in.combo = 2;
    CHECK(Pick(in).spell != SliceAndDice);
    in = RogueWith({ Premeditation, Hemorrhage }, { 0, 5, 20 });
    CHECK(Pick(in).spell == Hemorrhage);
}

TEST_CASE("LazyKey rogue: Hemo Seal Fate keeps Slice and Dice and Rupture, Eviscerate at 4, Hemorrhage", "[LazyKey]")
{
    Input in = HemoSealFate();
    TargetFor(in, Garrote, 18000);
    in.energy = 90;
    CHECK(Pick(in).spell == Hemorrhage);
    in.combo = 1;
    CHECK(Pick(in).spell == SliceAndDice);
    SelfFor(in, SliceAndDice, 20000);
    in.combo = 4;
    CHECK(Pick(in).spell == Rupture);
    TargetFor(in, Rupture, 16000);
    Drop(in.ready, Shank);
    CHECK(Pick(in).spell == Eviscerate);
    in.target_boss = true;
    in.combo = 5;
    CHECK(Pick(in).spell == ColdBlood);
    in.on_target.clear();
    in.target_auras.clear();
    in.combo = 0;
    CHECK(Pick(in).spell == GhostlyStrike);            // Garrote fell off
}
