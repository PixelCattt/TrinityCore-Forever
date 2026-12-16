# LazyKey: a one-button rotation

One key plays the character: each press casts the next spell of the player's class and role on the target, chosen by the server from
what the player knows, what is ready, what is already on the target and the resources. Every class has a rotation (the warlock its
own, `LazyLockRules.h`). It is a convenience for players, not a bot: it acts only when the player presses the key, as the player.

Moved from the Playerbot V2 module (`.playerbot lazy`, Karrz1), so a server gets it without building a bot module.

## Build and switch on

- CMake: `-DBUILD_LAZY_KEY=1`.
- Config: `worldserver.conf.d/lazy_key.conf.dist`, copy it to `lazy_key.conf` and set `LazyKey.Enable = 1`. Off by default: built
  but not enabled, `.lazy` only answers that it is turned off. Set it back to 0 to turn the command off without a rebuild.
- Database: `sql/custom/auth/2026_12_03_00_auth_command_lazy.sql` gives every player the command (permission 1005).

## Use

- `.lazy` casts the next spell for the role of the player's spec; `.lazy dps`, `.lazy tank`, `.lazy heal` play that role whatever the
  spec. Healers heal the most hurt group member in reach and fight when nobody is hurt.
- The add-on in `Addon/LazyKey` (copy it to the client's `Interface/AddOns`) binds the three forms to keys (Options, Keybindings,
  AddOns, "Lazy Key"). A key runs the command as the player's own chat line from a secure button, so it works in combat.
- The Classic client has one specialization per class, so the spec is taken from the vanilla talent spells the player knows
  (Shield Slam: Protection, Shadowform: Shadow...); a player whose build has none of them gets the class's damage spec and can name the
  role with the word.

## Builds and how much each is supported

Forever has no hard specs (points go in any tree), so the rotation is per build: each build in Wowhead Forever's talent-build guides
has its own priority list, picked by the talents only that build takes; the tree with the most points is the fallback. Not every
build matters equally. The target is the primary, mainstream DPS builds, played in groups and dungeons: the guides' priority lists
are written for those fights (elites, bosses, long fights), so that is where a list must be right. Solo questing uses the same
lists and gets them as they are. PvP support is best effort: we don't play PvP and don't assume most Forever players will; if that
turns out wrong, someone who plays it can fix its lists.

- **main**: the PvE builds players actually play, and the levelling lists every character goes through. Tested and tuned first; a
  failure here blocks a ship.
- **variant**: the guides' other PvE builds (flex talents, farming, a second dungeon build). Tested and fixed when broken, not tuned
  further.
- **fringe**: PvP builds and experimental hybrids. PvP builds have no list of their own: each plays the PvE list its talents are
  closest to (Arms PvP the Arms levelling list, Fury PvP the Fury list, Shockadin PvP the Shockadin list, Stormcaller the Elemental
  list, the Soul Link builds the list of their deepest tree). Never tuned, and never a reason to complicate a main list; a fringe
  failure does not hold up a ship.

Each rotation function carries a `// Support:` line with its tier.

| Class | main | variant | fringe |
| --- | --- | --- | --- |
| Warrior | Arms 32/17/2, Arms levelling, Fury 17/34/0 (raid and dungeon), 2H Fury 20/31/0 | | Arms PvP 35/16/0, Fury PvP 17/34/0 (Gore Drinker) |
| Paladin | Retribution Unsealed Wrath 12/8/31 | Shockadin 23/0/28 | Unsealed Wrath PvP 12/8/31, Shockadin PvP 21/0/30 |
| Hunter | Beast Mastery 31/20/0, Marksmanship 7/39/5 | Survival 16/10/25 (melee), 0/20/31 (weaving) | BM 31/16/4, MM 0/40/11, Survival 22/0/29 (PvP) |
| Rogue | Assassination 31/19/1, Combat 16/35/0, Subtlety 12/8/31 (the spec is rare in PvE) | Combat Backstab 13/33/5, Combat Venom 21/30/0, Hemo 28/2/21 | 16/14/21, Mutilate 31/8/12 (PvP) |
| Priest | Shadow 15/3/33, 13/0/38 | Smite (no Shadow talents) | Shadow PvP 16/3/32 |
| Shaman | Elemental 31/4/16, Enhancement 17/34/0 | Elemental 32/11/8, Enhancement dungeon 17/26/8 | Stormcaller 33/18/0, 30/0/21, 18/26/7, 0/19/32 (PvP) |
| Mage | Arcane/Fire 32/16/3, Fire 16/32/3, Frost 18/0/33 | Full Arcane 35/13/3, Frostfire 0/29/22, Frost solo 0/3/48 | Experimental 29/19/3; PvP 32/19/0, 21/28/2, 17/0/34 |
| Warlock | Wrack 35/11/5, SM Ruin 30/0/21, Destruction 14/4/33, Demonology Fire 2/31/18, levelling | Demonology Shadow 2/31/18, Destruction 14/6/31, 7/11/33 | Soul Link 0/21/30, 16/24/11; PvP 30/21/0, 20/31/0, 0/16/35 |
| Druid | Feral cat 9/32/10, Balance 31/0/13 | Feral 9/33/9 (open world), Balance 38/0/13, 35/0/16 | Feral 0/35/16, Balance 33/0/18 (PvP) |

Tanking and healing are separate roles (`.lazy tank|heal`), not builds in this table.

## Files

| File | What it does |
| --- | --- |
| `LazyKeyRules.h`, `LazyLockRules.h` | The decision, on plain numbers (no game objects): unit-tested in `tests/game/LazyKeyRules.cpp` and `tests/game/LazyLockRules.cpp`. |
| `LazyKeyPress.cpp`, `LazyLockPress.cpp` | Gather those numbers from the live player, cast the choice, take a refused spell out of the choice for a few seconds. |
| `LazyKeyGame.cpp` | The game actions, each on the road the client's own request takes (cast, swing, pet bar Attack, item use), and the facts the rules need (highest known rank, readiness, spec and role, power). |
| `LazyKeyScripts.cpp` | The `.lazy` command. |

Each press logs its choice at debug level under `module.lazykey` (`Logger.module.lazykey=2,Server` in `worldserver.conf` shows it).
