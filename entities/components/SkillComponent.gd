extends Node
class_name SkillComponent

@export var equipped_skills: Array[StringName] = [&"basic_attack"]
var _cooldowns: Dictionary = {}

func can_cast(skill_id: StringName) -> bool:
	if not equipped_skills.has(skill_id):
		return false
	return _cooldowns.get(skill_id, 0.0) <= 0.0

func cast(skill_id: StringName, target: Entity) -> Dictionary:
	if not can_cast(skill_id):
		return {}

	var owner := get_parent() as Entity
	if owner == null or target == null:
		return {}

	var result := Game.skill_executor.execute_skill(owner, target, skill_id)
	var skill: SkillDefinition = DataRegistry.get_skill(skill_id)
	if skill:
		_cooldowns[skill_id] = skill.cooldown_seconds
	return result

func _physics_process(delta: float) -> void:
	for key in _cooldowns.keys():
		_cooldowns[key] = maxf(0.0, _cooldowns[key] - delta)
