extends CharacterBody2D
class_name Entity

signal resources_changed(resources: ResourceComponent)

@export var entity_id: int = 0
@onready var stats: StatsComponent = $StatsComponent
@onready var resources: ResourceComponent = $ResourceComponent
@onready var combat: CombatComponent = $CombatComponent
@onready var status: StatusComponent = $StatusComponent
@onready var movement: MovementComponent = $MovementComponent
@onready var skills: SkillComponent = $SkillComponent

func apply_damage(result: Dictionary) -> void:
	resources.current_life = maxf(0.0, resources.current_life - result.get("final_damage", 0.0))
	resources_changed.emit(resources)
	if resources.current_life <= 0.0:
		EventBus.entity_died.emit(entity_id)
		queue_free()
