extends SceneTree

var _failures: Array[String] = []

func _initialize() -> void:
	DataRegistry.load_all_data()
	_test_formula_increased_more()
	_test_formula_resistance_clamp()
	_test_skill_executor_uses_resistance()
	_test_loot_table_roll()

	if _failures.is_empty():
		print("[PASS] All regression tests passed.")
		quit(0)
	else:
		for f in _failures:
			push_error(f)
		quit(1)

func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)

func _test_formula_increased_more() -> void:
	var out := FormulaService.apply_increased_and_more(100.0, 0.5, [1.2, 1.1])
	_expect(is_equal_approx(out, 198.0), "increased/more formula mismatch")

func _test_formula_resistance_clamp() -> void:
	var high_res := FormulaService.apply_resistance(100.0, 2.0, 0.0)
	var low_res := FormulaService.apply_resistance(100.0, -5.0, 0.0)
	_expect(is_equal_approx(high_res, 10.0), "high resistance clamp mismatch")
	_expect(is_equal_approx(low_res, 200.0), "low resistance clamp mismatch")

func _test_skill_executor_uses_resistance() -> void:
	var resolver := DamageResolver.new()
	var executor := SkillExecutor.new()
	executor.setup(resolver)

	var player_scene: PackedScene = load("res://entities/player/Player.tscn")
	var monster_scene: PackedScene = load("res://entities/monsters/BasicMonster.tscn")
	var caster := player_scene.instantiate() as Entity
	var target := monster_scene.instantiate() as Entity
	root.add_child(caster)
	root.add_child(target)
	caster.combat.base_attack_damage = 10.0

	var result := executor.execute_skill(caster, target, &"firebolt")
	_expect(result.get("final_damage", 0.0) > 0.0, "skill executor produced no damage")
	_expect(result.get("final_damage", 0.0) > 10.0, "expected negative fire resistance to increase damage")
	caster.queue_free()
	target.queue_free()

func _test_loot_table_roll() -> void:
	var loot := LootGenerator.new(9)
	var drop := loot.roll_drop_from_table(&"default_monster", 1)
	_expect(drop.has("base_id"), "loot drop missing base_id")
	_expect(drop.get("base_id") == "rusty_sword", "loot drop expected rusty_sword from default table")
