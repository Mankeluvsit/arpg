extends Entity
class_name Player

@onready var movement: MovementComponent = $MovementComponent
@onready var skills: SkillComponent = $SkillComponent
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

const CLICK_TARGET_RADIUS := 48.0

func _ready() -> void:
	super._ready()
	add_to_group("player")
	resources.resist_profile_id = &"player_default"

func _physics_process(_delta: float) -> void:
	var input_vector := Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)
	velocity = movement.compute_velocity(input_vector)
	move_and_slide()
	_update_animation(input_vector)

	if Input.is_action_just_pressed("primary_skill"):
		var skill_id := &"basic_attack"
		var target := _select_target_for_click(Input.get_global_mouse_position(), skill_id)
		if target:
			skills.cast(skill_id, target)

func _update_animation(input_vector: Vector2) -> void:
	if input_vector.length() > 0.1:
		anim_sprite.play(&"run")
	else:
		anim_sprite.play(&"idle")

func _select_target_for_click(click_world: Vector2, skill_id: StringName) -> Entity:
	var skill: SkillDefinition = DataRegistry.get_skill(skill_id)
	var max_range := skill.cast_range if skill else 280.0

	var best_under_cursor: Entity
	var best_cursor_dist := CLICK_TARGET_RADIUS
	var best_fallback: Entity
	var best_score := INF

	for node in get_tree().get_nodes_in_group("enemies"):
		var enemy := node as Entity
		if enemy == null:
			continue

		var distance_to_player := global_position.distance_to(enemy.global_position)
		if distance_to_player > max_range:
			continue

		var distance_to_click := click_world.distance_to(enemy.global_position)
		if distance_to_click < best_cursor_dist:
			best_cursor_dist = distance_to_click
			best_under_cursor = enemy

		var weighted_score := (distance_to_click * 0.7) + (distance_to_player * 0.3)
		if weighted_score < best_score:
			best_score = weighted_score
			best_fallback = enemy

	return best_under_cursor if best_under_cursor else best_fallback
