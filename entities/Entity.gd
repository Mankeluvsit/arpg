extends CharacterBody2D
class_name Entity

@export var entity_id: int = 0
@onready var stats: StatsComponent = $StatsComponent
@onready var resources: ResourceComponent = $ResourceComponent
@onready var combat: CombatComponent = $CombatComponent
@onready var status: StatusComponent = $StatusComponent

func _ready() -> void:
	if entity_id == 0:
		entity_id = get_instance_id()
	Game.register_entity(self)

func _exit_tree() -> void:
	Game.unregister_entity(entity_id)

func apply_damage(result: Dictionary) -> void:
	resources.current_life = maxf(0.0, resources.current_life - result.get("final_damage", 0.0))
	if resources.current_life <= 0.0:
		_on_death()

func _on_death() -> void:
	if is_in_group("enemies") and self is BasicMonster:
		var monster := self as BasicMonster
		var definition := DataRegistry.get_monster(monster.monster_id)
		if definition:
			var drop := Game.loot_generator.roll_drop_from_table(definition.loot_table_id, 1)
			EventBus.loot_dropped.emit(global_position, [drop])
	EventBus.entity_died.emit(entity_id)
	queue_free()
