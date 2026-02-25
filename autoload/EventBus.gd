extends Node

signal damage_committed(result: Dictionary)
signal entity_died(entity_id: int)
signal status_applied(entity_id: int, status_id: StringName)
signal loot_dropped(position: Vector2, items: Array)

func emit_safe(signal_name: StringName, payload: Variant = null) -> void:
	if payload == null:
		emit_signal(signal_name)
	else:
		emit_signal(signal_name, payload)
