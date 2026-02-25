extends RefCounted
class_name FormulaService

static func apply_increased_and_more(base_value: float, increased_pct: float, more_multipliers: Array[float]) -> float:
	var value := base_value * (1.0 + increased_pct)
	for mult in more_multipliers:
		value *= mult
	return value

static func apply_resistance(damage: float, resistance_pct: float, penetration_pct: float = 0.0) -> float:
	var effective_res := clampf(resistance_pct - penetration_pct, -1.0, 0.9)
	return damage * (1.0 - effective_res)
