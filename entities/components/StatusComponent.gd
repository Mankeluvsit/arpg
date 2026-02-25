extends Node
class_name StatusComponent

var status_engine: StatusEngine

func _ready() -> void:
	status_engine = StatusEngine.new()
	add_child(status_engine)
