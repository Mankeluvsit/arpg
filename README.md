# ARPG Godot Scaffold

This repository now includes a first-pass implementation scaffold derived from `ARCHITECTURE.md`.

## What is included
- Godot project bootstrap (`project.godot`) with autoload services.
- A starter runtime loop scene (`world/maps/MainArena.tscn`).
- Core deterministic combat classes (`DamageContext`, `DamageResolver`, `FormulaService`).
- Entity/component scripts for player/monster shared behavior.
- Basic status engine, chunk streamer, loot generator, AI state machine, and HUD binder.
- Initial test stub for combat formula validation.

## Next steps
1. Open in Godot 4.2+ and let it import scripts.
2. Create actual scenes for player, monsters, and HUD using the component scripts.
3. Wire `DamageResolver` into skill execution.
4. Replace placeholder data loading in `DataRegistry` with `.tres` definitions.
