extends CanvasLayer
class_name HudController

@export var health_bar_path: NodePath
@export var mana_bar_path: NodePath
var _resources: ResourceComponent

func bind_resources(resources: ResourceComponent) -> void:
	_resources = resources
	_refresh()

func _process(_delta: float) -> void:
	if _resources:
		_refresh()

func _refresh() -> void:
	var health_bar := get_node_or_null(health_bar_path)
	if health_bar and health_bar.has_method("set_value"):
		health_bar.set_value(_resources.current_life / maxf(1.0, _resources.max_life))

	var mana_bar := get_node_or_null(mana_bar_path)
	if mana_bar and mana_bar.has_method("set_value"):
		mana_bar.set_value(_resources.current_mana / maxf(1.0, _resources.max_mana))
