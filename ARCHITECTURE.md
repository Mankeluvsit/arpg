# 2D Isometric ARPG (PoE-scale) — Godot System Architecture

This document converts your full feature list into a buildable architecture for a **solo Godot project**.
It is organized to let you ship in layers (vertical slices) instead of trying to build all systems at once.

## 1) Technical Foundations

## 1.1 Engine and project baseline
- **Engine**: Godot 4.x (2D renderer with custom shaders for isometric feel).
- **Language**: GDScript for iteration speed; move hot-path systems to C# or GDExtension later.
- **Fixed simulation**: Run combat/math in `_physics_process` for deterministic-ish behavior.
- **Data-driven content**: Keep skills, items, monsters, affixes, and map mods in external resources (`.tres`, `.res`, JSON, or CSV importers).

## 1.2 Isometric rendering model
- Use a top-down world with isometric transform:
  - world-to-screen transform helper for click targeting and placement.
  - depth sorting by y + explicit layer offsets.
- Tilemap chunk streaming:
  - load/unload chunks around player.
  - keep collision/nav chunks synchronized.
- Effects stack:
  - shader library (rarity glow, corruption tint, hit flash).
  - particle presets per damage type and status effect.
  - post-processing pass (bloom, hit stop feel, screen shake).

## 1.3 Scene and folder architecture
Suggested high-level layout:

```text
project/
  autoload/
    Game.gd
    EventBus.gd
    SaveService.gd
    DataRegistry.gd
  core/
    math/
    rng/
    tags/
    formulas/
  combat/
    damage/
    mitigation/
    status/
    execution/
  entities/
    player/
    monsters/
    minions/
    projectiles/
  items/
    bases/
    affixes/
    crafting/
    loot/
  world/
    generation/
    maps/
    biome/
    encounters/
  ai/
    bt/
    states/
    blackboard/
  ui/
    hud/
    inventory/
    tooltips/
    loot_filter/
  net/ (optional)
  tests/
```

---

## 2) Core Runtime Architecture

## 2.1 Entity model
Use a **component-style setup** (light ECS style without overengineering):
- `Entity` node with modular components:
  - `StatsComponent`
  - `ResourceComponent` (life, mana, energy shield)
  - `CombatComponent`
  - `SkillComponent`
  - `StatusComponent`
  - `MovementComponent`
  - `AIComponent` (if non-player)
- Component communication via event bus signals + typed payloads.

This makes it easy to share logic between player, monsters, summons, bosses.

## 2.2 Deterministic combat pipeline
Single pipeline for all hits/DoT ticks:
1. Build `DamageContext` (source, target, skill, tags, hit result state).
2. Apply pre-hit conversions (phys→elemental/chaos, taken-as logic).
3. Roll accuracy/evasion/block/suppression/dodge where relevant.
4. Apply mitigation layers in strict order.
5. Apply on-hit hooks.
6. Apply ailment eligibility and scaling.
7. Commit resource changes and emit combat events.

Keep this in one service (`DamageResolver`) to avoid logic drift.

## 2.3 Data contracts
Every major system should consume explicit data objects:
- `SkillDefinition`
- `SupportModifier`
- `ItemBaseDefinition`
- `AffixDefinition`
- `MonsterArchetype`
- `MapDefinition`
- `StatusEffectDefinition`

This enables content scaling without rewriting code.

---

## 3) Mapping your 15 systems into implementation modules

## 3.1 Core Engine Layer
- Rendering: isometric transform helper, chunked tile streaming, y-sort policy, shader/material registry.
- Physics/collision: separate hit/hurt layers, projectile traces, AoE overlap service, terrain mask + navigation grid.
- Input: action map + rebinding save file, input buffer queue, target selector (mouse priority + fallback auto-target), controller radial UI.

## 3.2 Combat System
- Damage model module:
  - additive vs multiplicative buckets (`increased` vs `more`).
  - typed damage containers.
  - conversion graph (ordered, capped).
  - penetration and resistance resolver.
  - DoT scheduler.
- Mitigation module:
  - armor formula service.
  - evasion/accuracy roll service.
  - ES/life split and overflow rules.
  - conditional reducers (fortify-like effects, stance effects).
- Status module:
  - centralized status engine with stacking policies (`replace`, `refresh`, `additive`, `independent stacks`).
- Skill execution:
  - cast timeline (windup, release, recovery, cancel windows).
  - trigger bus (`on_hit`, `on_kill`, `on_crit`, `on_block`, etc.).

## 3.3 Character Progression
- Base/derived stats as formula graph.
- Passive tree as graph data with path validation + allocated-node cache.
- Skill/support system as socket/link graph.
- Ascendancy as gated subgraph unlocked through milestones.

## 3.4 Itemization
- Item object = base + rarity + affix list + influence/corruption flags + sockets/links.
- Affix rolling service:
  - weighted pools by item class/ilvl/tags.
  - tier selection logic.
  - mod group blocking.
- Crafting ops modeled as transactions for rollback/testing.
- Economy simulator as offline scripts (Monte Carlo) against drop/affix configs.

## 3.5 World and Content
- Procedural map assembler from room/segment templates + connector rules.
- Spawn director controls density, rarity packs, elite injection.
- Boss encounter scripts as timeline/state assets (phase transitions, arena triggers).
- League mechanics as plug-in modifiers that register world/event hooks.

## 3.6 AI
- Hybrid: behavior trees for normal mobs + scripted controllers for bosses.
- Common blackboard schema (threat table, last seen player pos, cooldown memory).
- Pathfinding abstraction (grid now, navmesh later).

## 3.7 Multiplayer (optional future lane)
- Keep current systems server-authoritative-ready:
  - command objects for input.
  - deterministic-ish combat commands.
  - validated damage events.
- Delay full networking until single-player vertical slice is stable.

## 3.8 UI/UX
- HUD bound to reactive player state store.
- Inventory with strict transaction rules (no dupes): move/split/stack atomic ops.
- Tooltip engine that composes base + affix + comparison deltas.
- Loot filter DSL parser (start with JSON rules, evolve into text DSL later).

## 3.9 Save/Persistence
- Versioned save schema.
- Character + stash + world-state snapshots.
- Integrity hashes and migration handlers per version.

## 3.10 Analytics/Instrumentation
- Event stream (drops, deaths, clear speed, skill usage).
- Local debug dashboards (CSV or sqlite).
- Regression alerts for drop rates and TTK drift via test scripts.

## 3.11 Testing
- Deterministic combat test runner (seeded RNG).
- Property-based tests for affix rolls and loot legality.
- Replay tests for encounters.
- Performance scenes for stress (projectiles, mobs, loot explosions).

## 3.12 Content Pipeline
- Import conventions for sprites/VFX/audio.
- Localization key registry.
- Patch manifest format for hotfixing data.

## 3.13 Endgame
- Map tier and modifier stack model.
- Reward curve functions controlled by data tables.
- Boss ladder with unlock conditions + completion flags.

## 3.14 Security
- Save tamper checks (hash + signature strategy).
- Duplication prevention via inventory transaction IDs.
- RNG integrity logging for suspicious streak analysis.

## 3.15 Build/Deployment
- CI for exports + smoke tests.
- Crash dumps + telemetry uploader.
- Channel strategy (dev/beta/release) with save compatibility notes.

---

## 4) Recommended build order for a solo developer

## Phase A — Combat Vertical Slice (6–10 weeks)
- One map tileset.
- One player class.
- 6–10 skills with support interactions.
- 12–20 monster types + 1 boss.
- Basic item bases + magic/rare + simple crafting currency.
- Core HUD, inventory, drops, save/load.

Goal: “kill monsters, loot upgrades, beat boss, save character.”

## Phase B — Progression Spine (8–12 weeks)
- Passive tree MVP.
- Expanded item/affix pool.
- Status/ailment full rules.
- Better AI and encounter variety.
- Map generation v1.

Goal: multiple viable builds and repeatable runs.

## Phase C — Endgame + Economy (ongoing)
- Map tiers/modifiers.
- Boss ladder.
- Crafting depth.
- Loot filter.
- Balance analytics loop.

Goal: long-term replayability.

## Phase D — Hardening
- Performance optimization passes.
- Content tools and automation.
- Optional networking prototype.

---

## 5) Non-negotiable engineering rules

1. **All combat math in one resolver path** (no duplicate formulas in skills).
2. **Everything data-driven** (skills/items/monsters/map mods).
3. **Seeded RNG support** for reproducibility.
4. **Version every save and content table**.
5. **Add tests when adding formulas** (damage, mitigation, affix rolling).
6. **Instrument balance from day one**.

---

## 6) MVP cut list (to protect scope)
If you are solo, delay these until after a strong single-player loop:
- Multiplayer authority/reconciliation.
- Full trade economy.
- Extremely large passive tree.
- Complex seasonal mechanic framework.

Ship a polished core loop first, then scale breadth.

---

## 7) First concrete implementation milestones (next 14 days)

1. Create project skeleton and autoload services.
2. Implement `Entity + Components` base.
3. Implement `DamageResolver` with tests (flat damage, increased/more, resistance).
4. Implement one melee skill and one projectile skill.
5. Implement one ailment (ignite) end-to-end.
6. Implement drop generation for normal/magic/rare.
7. Implement save/load for character + inventory.
8. Build one complete playable arena + boss.

If you complete these milestones, you will have a real ARPG core, not just scaffolding.
