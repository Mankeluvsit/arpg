extends Node

var world_root: Node

func _ready() -> void:
	DataRegistry.load_all_data()

func bootstrap_world(root: Node) -> void:
	world_root = root
	print("ARPG scaffold bootstrapped.")
