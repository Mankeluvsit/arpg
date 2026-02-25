extends Node
class_name MovementComponent

@export var move_speed: float = 220.0

func compute_velocity(input_vector: Vector2) -> Vector2:
	return input_vector.normalized() * move_speed
