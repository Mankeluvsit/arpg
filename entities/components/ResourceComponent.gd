extends Node
class_name ResourceComponent

@export var max_life: float = 100.0
@export var current_life: float = 100.0
@export var max_mana: float = 50.0
@export var current_mana: float = 50.0
@export var max_energy_shield: float = 0.0
@export var current_energy_shield: float = 0.0
@export var resist_profile_id: StringName = &"none"

func get_resistance(damage_type: StringName) -> float:
	var profile := DataRegistry.get_resist_profile(resist_profile_id)
	if profile == null:
		return 0.0
	return profile.get_resistance(damage_type)
