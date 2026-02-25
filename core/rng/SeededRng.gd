extends RefCounted
class_name SeededRng

var _random := RandomNumberGenerator.new()
var seed_value: int = 1

func set_seed(value: int) -> void:
	seed_value = value
	_random.seed = value

func randf() -> float:
	return _random.randf()

func randi_range(from: int, to: int) -> int:
	return _random.randi_range(from, to)
