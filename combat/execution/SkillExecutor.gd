extends Node
class_name SkillExecutor

var _damage_resolver: DamageResolver

func setup(damage_resolver: DamageResolver) -> void:
	_damage_resolver = damage_resolver

func execute_skill(caster: Entity, target: Entity, skill_id: StringName) -> Dictionary:
	if caster == null or target == null:
		return {}

	var skill: SkillDefinition = DataRegistry.get_skill(skill_id)
	if skill == null:
		push_warning("Skill not found: %s" % skill_id)
		return {}

	var context := caster.combat.build_context(caster.entity_id, target.entity_id, skill.damage_type)
	context.base_damage = (context.base_damage * skill.base_damage_multiplier) + skill.added_flat_damage
	context.resistance_pct = target.resources.get_resistance(skill.damage_type)
	return _damage_resolver.resolve(context)
