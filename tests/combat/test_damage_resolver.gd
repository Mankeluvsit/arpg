extends RefCounted

# Minimal deterministic checks for DamageResolver formulas.
# Hook this into your preferred Godot test runner (e.g., GUT/WAT).

func test_flat_damage_pipeline() -> void:
	var resolver := DamageResolver.new()
	var ctx := DamageContext.new()
	ctx.base_damage = 100.0
	ctx.increased_pct = 0.50
	ctx.more_multipliers = [1.20]
	ctx.resistance_pct = 0.25
	ctx.penetration_pct = 0.10

	var result := resolver.resolve(ctx)
	# 100 * 1.5 * 1.2 = 180 pre-mitigation
	# effective resistance 15% -> 153 final
	assert(is_equal_approx(result["final_damage"], 153.0))
