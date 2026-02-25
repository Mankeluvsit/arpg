extends Resource
class_name ResistProfileDefinition

@export var id: StringName
@export var physical_resistance: float = 0.0
@export var fire_resistance: float = 0.0
@export var cold_resistance: float = 0.0
@export var lightning_resistance: float = 0.0
@export var chaos_resistance: float = 0.0

func get_resistance(damage_type: StringName) -> float:
	match damage_type:
		&"physical":
			return physical_resistance
		&"fire":
			return fire_resistance
		&"cold":
			return cold_resistance
		&"lightning":
			return lightning_resistance
		&"chaos":
			return chaos_resistance
		_:
			return 0.0
