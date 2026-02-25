extends Resource
class_name MonsterDefinition

@export var id: StringName
@export var display_name: String = ""
@export var base_life: float = 40.0
@export var base_damage: float = 8.0
@export var move_speed: float = 140.0
@export var resist_profile_id: StringName = &"none"
@export var loot_table_id: StringName = &"default"
@export var skill_ids: Array[StringName] = [&"basic_attack"]
