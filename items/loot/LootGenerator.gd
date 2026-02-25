extends RefCounted
class_name LootGenerator

const RARITIES := [&"normal", &"magic", &"rare"]

var rng := SeededRng.new()

func _init(seed_value: int = 1) -> void:
	rng.set_seed(seed_value)

func roll_drop(item_level: int) -> Dictionary:
	var rarity := _roll_rarity()
	return {
		"base_id": "sword_rusty",
		"item_level": item_level,
		"rarity": rarity,
		"affixes": _roll_affixes(rarity),
	}

func _roll_rarity() -> StringName:
	var roll := rng.randf()
	if roll < 0.75:
		return RARITIES[0]
	if roll < 0.95:
		return RARITIES[1]
	return RARITIES[2]

func _roll_affixes(rarity: StringName) -> Array:
	if rarity == &"normal":
		return []
	if rarity == &"magic":
		return ["+life"]
	return ["+life", "+resistance"]
