extends Node
class_name StatusEngine

var _active_by_entity: Dictionary = {}

func apply_status(entity_id: int, effect: StatusEffect) -> void:
	if not _active_by_entity.has(entity_id):
		_active_by_entity[entity_id] = {}
	var statuses: Dictionary = _active_by_entity[entity_id]
	var key := str(effect.status_id)

	if not statuses.has(key):
		statuses[key] = effect
	else:
		var current: StatusEffect = statuses[key]
		match effect.stack_policy:
			StatusEffect.StackPolicy.REPLACE:
				statuses[key] = effect
			StatusEffect.StackPolicy.REFRESH:
				current.remaining = maxf(current.remaining, effect.duration)
			StatusEffect.StackPolicy.ADDITIVE:
				current.stacks += effect.stacks
				current.remaining = maxf(current.remaining, effect.duration)
			StatusEffect.StackPolicy.INDEPENDENT:
				statuses["%s_%d" % [key, Time.get_ticks_usec()]] = effect

	EventBus.status_applied.emit(entity_id, effect.status_id)

func tick(delta: float) -> void:
	for entity_id in _active_by_entity.keys():
		var statuses: Dictionary = _active_by_entity[entity_id]
		var removals: Array[String] = []
		for key in statuses.keys():
			var effect: StatusEffect = statuses[key]
			effect.remaining -= delta
			if effect.remaining <= 0.0:
				removals.append(key)
		for key in removals:
			statuses.erase(key)
