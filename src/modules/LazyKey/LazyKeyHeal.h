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

// LazyKey healing (see LazyKeyRules.h): the heal for the most hurt group member.
#pragma once

#include "LazyKeyDruid.h"
#include "LazyKeyPaladin.h"
#include "LazyKeyPriest.h"
#include "LazyKeyShaman.h"

namespace LazyKey {

// ---------------------------------------------------------------------------------------------------------------------------- healing

struct HealKit
{
    uint32_t hot = 0;        // kept on the healee
    uint32_t fast = 0;       // emergencies
    uint32_t main = 0;       // the efficient heal
    uint32_t big = 0;        // the large heal, when known
    uint32_t group = 0;      // several hurt
    uint32_t shield = 0;     // absorb, not while Weakened Soul
    uint32_t instant = 0;    // instant emergency heal (Holy Shock, Swiftmend)
};

inline HealKit KitOf(uint8_t cls)
{
    using namespace Id;
    HealKit k;
    switch (cls)
    {
        case kPaladin: k.fast = FlashOfLight; k.main = HolyLight; k.instant = HolyShock; break;
        case kPriest:  k.hot = Renew; k.fast = FlashHeal; k.main = Heal; k.big = GreaterHeal; k.group = PrayerOfHealing; k.shield = PowerWordShield; break;
        case kShaman:  k.fast = LesserHealingWave; k.main = HealingWave; k.group = ChainHeal; break;
        case kDruid:   k.hot = Rejuvenation; k.fast = Regrowth; k.main = HealingTouch; k.instant = Swiftmend; break;
        default: break;
    }
    return k;
}

inline bool CanHeal(uint8_t cls) { return cls == kPaladin || cls == kPriest || cls == kShaman || cls == kDruid; }

// The heal for the most hurt group member, or nothing when nobody needs one.
inline Choice PickHeal(Input const& in)
{
    using namespace Id;
    if (!in.has_healee || !CanHeal(in.cls))
        return Nothing("nobody to heal");
    HealKit const k = KitOf(in.cls);
    int const h = in.healee_hp_pct;
    if (h >= 95)
        return Nothing("everyone is healthy");
    // Heals need the caster form.
    if (in.cls == kDruid && in.form != Form::None && in.form != Form::Moonkin && h <= 70)
    {
        Choice c = Nothing("leave form to heal");
        c.cancel_form = true;
        return c;
    }
    At const at = in.healee_is_self ? At::Self : At::Healee;
    bool const lesser_known = Knows(in, LesserHeal) && !Knows(in, Heal);
    uint32_t const main = Knows(in, k.main) ? k.main : (in.cls == kPriest && lesser_known ? LesserHeal : k.main);

    if (h <= 35)
    {
        if (k.shield && Can(in, k.shield) && !In(in.on_healee, WeakenedSoul) && !In(in.on_healee, k.shield)) return Cast(k.shield, at, "emergency: shield");
        if (k.instant && Can(in, k.instant) && (k.instant != Swiftmend || In(in.on_healee, Rejuvenation) || In(in.on_healee, Regrowth)))
            return Cast(k.instant, at, "emergency: instant heal");
        if (in.cls == kShaman && Can(in, ShamanSwiftness)) return Cast(ShamanSwiftness, At::Self, "emergency: Nature's Swiftness");
        if (in.cls == kDruid && Can(in, DruidSwiftness)) return Cast(DruidSwiftness, At::Self, "emergency: Nature's Swiftness");
        if (k.fast && Can(in, k.fast)) return Cast(k.fast, at, "emergency: fast heal");
        if (Can(in, main)) return Cast(main, at, "emergency: main heal");
    }
    if (in.hurt_count >= 3 && k.group && Can(in, k.group) && in.mana_pct >= 20)
        return Cast(k.group, k.group == ChainHeal ? at : At::Self, "three or more hurt: group heal");
    if (h <= 85 && k.hot && Can(in, k.hot) && !In(in.on_healee, k.hot))
        return Cast(k.hot, at, "HoT missing");
    if (h <= 85 && k.shield && in.cls == kPriest && h <= 60 && Can(in, k.shield) && !In(in.on_healee, WeakenedSoul) && !In(in.on_healee, k.shield))
        return Cast(k.shield, at, "shield before the heal");
    if (h <= 50 && k.big && Can(in, k.big) && in.mana_pct >= 30) return Cast(k.big, at, "big gap: large heal");
    if (h <= 75 && Can(in, main)) return Cast(main, at, "gap: main heal");
    if (h <= 75 && k.fast && Can(in, k.fast)) return Cast(k.fast, at, "gap: fast heal (main not ready)");
    return Nothing("small gap: no heal yet");
}

} // namespace LazyKey
