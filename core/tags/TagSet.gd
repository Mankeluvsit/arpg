extends RefCounted
class_name TagSet

var _tags: Dictionary = {}

func add(tag: StringName) -> void:
	_tags[tag] = true

func has(tag: StringName) -> bool:
	return _tags.has(tag)

func as_array() -> Array[StringName]:
	return _tags.keys()
