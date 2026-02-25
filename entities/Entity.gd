extends CharacterBody2D
class_name Entity

@export var entity_id: int = 0
@onready var stats: StatsComponent = $StatsComponent
@onready var resources: ResourceComponent = $ResourceComponent
@onready var combat: CombatComponent = $CombatComponent
@onready var status: StatusComponent = $StatusComponent

func apply_damage(result: Dictionary) -> void:
	resources.current_life = maxf(0.0, resources.current_life - result.get("final_damage", 0.0))
	if resources.current_life <= 0.0:
		EventBus.entity_died.emit(entity_id)
