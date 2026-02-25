extends Node
class_name SkillExecutor

var _damage_resolver: DamageResolver

func _ready() -> void:
	_damage_resolver = DamageResolver.new()
	add_child(_damage_resolver)

func execute_skill(caster: Entity, target: Entity, skill_id: StringName) -> Dictionary:
	if caster == null or target == null:
		return {}

	var definition := DataRegistry.get_skill(skill_id)
	if definition == null:
		return {}

	var context := caster.combat.build_context(caster.entity_id, target.entity_id, definition.damage_type)
	context.base_damage = definition.base_damage
	context.resistance_pct = target.combat.resistance_pct

	var result := _damage_resolver.resolve(context)
	target.apply_damage(result)
	return result
