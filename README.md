# ARPG Godot Scaffold

This repository now includes a first-pass implementation scaffold derived from `ARCHITECTURE.md`.

## What is included
- Godot project bootstrap (`project.godot`) with autoload services.
- Playable starter arena (`world/maps/MainArena.tscn`) that spawns a player, a monster, and the HUD.
- Core deterministic combat classes (`DamageContext`, `DamageResolver`, `FormulaService`).
- Skill execution wiring (`SkillComponent` + `SkillExecutor`) that resolves damage through `DamageResolver`.
- Entity/component scenes for `Player` and `Monster` using shared component scripts.
- `.tres`-driven data registry loading for skills, monster archetypes, and item bases.
- Basic status engine, chunk streamer, loot generator, AI state machine, and HUD binder.
- Initial test stub for combat formula validation.

## Run
1. Open the project in Godot 4.2+.
2. Play `MainArena.tscn` (configured as main scene).
3. Move with `WASD` and use left-click (`primary_skill`) to attack the nearby monster.

## Next steps
1. Add real hitboxes/projectiles and target validation in `SkillExecutor`.
2. Expand `.tres` datasets (affixes, supports, monster abilities).
3. Add map chunk content and encounter director logic.
4. Integrate a Godot test runner (GUT/WAT) in CI and execute formula/loot tests.
