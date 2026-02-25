extends Entity

@export var monster_id: StringName = &"zombie"

func _ready() -> void:
	add_to_group("monsters")
	_apply_monster_definition()

func _apply_monster_definition() -> void:
	var definition := DataRegistry.get_monster(monster_id)
	if definition == null:
		return

	resources.max_life = definition.max_life
	resources.current_life = definition.max_life
	combat.base_attack_damage = definition.base_damage
	combat.resistance_pct = definition.resistance_pct
	resources_changed.emit(resources)
