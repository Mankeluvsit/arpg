extends CanvasLayer
class_name HudController

@export var health_bar_path: NodePath
@export var mana_bar_path: NodePath
@export var health_label_path: NodePath

var _bound_entity: Entity

func bind_entity(entity: Entity) -> void:
	_bound_entity = entity
	if _bound_entity != null:
		_bound_entity.resources_changed.connect(_on_resources_changed)
		_on_resources_changed(_bound_entity.resources)

func _on_resources_changed(resources: ResourceComponent) -> void:
	var health_bar := get_node_or_null(health_bar_path)
	if health_bar and health_bar.has_method("set_value"):
		health_bar.set_value(resources.current_life / maxf(1.0, resources.max_life))

	var mana_bar := get_node_or_null(mana_bar_path)
	if mana_bar and mana_bar.has_method("set_value"):
		mana_bar.set_value(resources.current_mana / maxf(1.0, resources.max_mana))

	var label := get_node_or_null(health_label_path)
	if label and label is Label:
		label.text = "HP: %.0f / %.0f" % [resources.current_life, resources.max_life]
