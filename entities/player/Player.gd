extends Entity

func _ready() -> void:
	add_to_group("player")

func _physics_process(_delta: float) -> void:
	var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = movement.compute_velocity(input_vector)
	move_and_slide()

	if Input.is_action_just_pressed("primary_skill"):
		var target := _find_closest_monster(250.0)
		if target != null:
			skills.cast_primary(target)

func _find_closest_monster(max_range: float) -> Entity:
	var best: Entity
	var best_dist_sq := max_range * max_range
	for node in get_tree().get_nodes_in_group("monsters"):
		if node is Entity:
			var dist_sq := global_position.distance_squared_to(node.global_position)
			if dist_sq < best_dist_sq:
				best = node
				best_dist_sq = dist_sq
	return best
