extends Node
class_name StateMachine

var current_state: StringName = &"idle"
var context: Dictionary = {}

func set_state(next_state: StringName) -> void:
	current_state = next_state

func tick(_delta: float) -> void:
	match current_state:
		&"idle":
			pass
		&"chase":
			pass
		&"attack":
			pass
