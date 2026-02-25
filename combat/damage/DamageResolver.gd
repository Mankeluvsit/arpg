extends Node
class_name DamageResolver

func resolve(context: DamageContext) -> Dictionary:
	var pre_mitigation := FormulaService.apply_increased_and_more(
		context.base_damage,
		context.increased_pct,
		context.more_multipliers
	)
	var final_damage := FormulaService.apply_resistance(
		pre_mitigation,
		context.resistance_pct,
		context.penetration_pct
	)

	var result := {
		"source_id": context.source_id,
		"target_id": context.target_id,
		"damage_type": context.damage_type,
		"pre_mitigation": pre_mitigation,
		"final_damage": maxf(0.0, final_damage),
		"is_dot": context.is_dot,
	}

	EventBus.damage_committed.emit(result)
	return result
