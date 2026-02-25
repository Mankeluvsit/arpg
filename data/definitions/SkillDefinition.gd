extends Resource
class_name SkillDefinition

@export var id: StringName
@export var display_name: String = ""
@export var base_damage_multiplier: float = 1.0
@export var added_flat_damage: float = 0.0
@export var cooldown_seconds: float = 0.0
@export var damage_type: StringName = &"physical"
@export var cast_range: float = 280.0
