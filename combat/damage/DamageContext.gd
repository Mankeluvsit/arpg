extends RefCounted
class_name DamageContext

var source_id: int
var target_id: int
var base_damage: float = 0.0
var increased_pct: float = 0.0
var more_multipliers: Array[float] = []
var resistance_pct: float = 0.0
var penetration_pct: float = 0.0
var damage_type: StringName = &"physical"
var is_dot: bool = false

func to_dict() -> Dictionary:
	return {
		"source_id": source_id,
		"target_id": target_id,
		"base_damage": base_damage,
		"increased_pct": increased_pct,
		"more_multipliers": more_multipliers,
		"resistance_pct": resistance_pct,
		"penetration_pct": penetration_pct,
		"damage_type": damage_type,
		"is_dot": is_dot,
	}
