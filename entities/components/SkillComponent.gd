extends Node
class_name SkillComponent

var equipped_skills: Array[StringName] = []

func can_cast(skill_id: StringName) -> bool:
	return equipped_skills.has(skill_id)
