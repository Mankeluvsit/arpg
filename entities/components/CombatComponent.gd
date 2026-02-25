extends Node
class_name CombatComponent

@export var base_attack_damage: float = 10.0
@export var increased_damage_pct: float = 0.0
@export var more_damage_multipliers: Array[float] = []
@export var resistance_pct: float = 0.0

func build_context(source_id: int, target_id: int, damage_type: StringName = &"physical") -> DamageContext:
	var ctx := DamageContext.new()
	ctx.source_id = source_id
	ctx.target_id = target_id
	ctx.base_damage = base_attack_damage
	ctx.increased_pct = increased_damage_pct
	ctx.more_multipliers = more_damage_multipliers
	ctx.damage_type = damage_type
	return ctx
