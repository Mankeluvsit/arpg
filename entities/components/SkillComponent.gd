extends Node
class_name SkillComponent

@export var equipped_skills: Array[StringName] = [&"basic_attack"]
@export var primary_skill: StringName = &"basic_attack"

@onready var skill_executor: SkillExecutor = $SkillExecutor

func can_cast(skill_id: StringName) -> bool:
	return equipped_skills.has(skill_id)

func cast(skill_id: StringName, target: Entity) -> Dictionary:
	if not can_cast(skill_id):
		return {}
	return skill_executor.execute_skill(owner as Entity, target, skill_id)

func cast_primary(target: Entity) -> Dictionary:
	return cast(primary_skill, target)
