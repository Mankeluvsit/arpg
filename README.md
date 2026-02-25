# ARPG Godot Scaffold

This repository includes a playable starter loop and data-driven foundations for a 2D isometric ARPG in Godot 4.

## Implemented now
- Playable **Player + BasicMonster + HUD** arena scene.
- Placeholder **sprites**, simple **animation states** (`idle/run/attack`), and explicit **hitbox/hurtbox** nodes in both entities.
- Click-to-world targeting with priority:
  1) enemy under cursor radius, then
  2) weighted fallback by click distance + player distance.
- Data-driven registries loaded from `.tres` resources:
  - skills (`basic_attack`, `heavy_strike`, `firebolt`)
  - resist profiles (`player_default`, `zombie_default`)
  - loot tables (`default_monster`)
- Skill execution pipeline wired as:
  `SkillComponent -> SkillExecutor -> DamageResolver`
  with target resistance resolved from resist profiles.
- Loot generation now supports loot-table-driven rolls.

## Controls
- **WASD**: movement
- **Left Mouse**: cast `basic_attack` at click-priority target

## Automated tests
- Regression runner: `tests/run_tests.gd`
- CI workflow: `.github/workflows/godot-tests.yml`
- CI command: `godot --headless --path . --script res://tests/run_tests.gd`

## Next steps
1. Replace placeholder sprites with directional sheets and animation trees.
2. Move skill VFX/projectiles into dedicated scene-based skill actions.
3. Add map-level spawn director and loot drop visualization.
4. Expand formula tests for armor/evasion/block/suppression chains.
