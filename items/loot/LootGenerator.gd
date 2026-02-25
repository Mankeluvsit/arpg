extends RefCounted
class_name LootGenerator

var rng := SeededRng.new()

func _init(seed_value: int = 1) -> void:
	rng.set_seed(seed_value)

func roll_drop_from_table(loot_table_id: StringName, item_level: int) -> Dictionary:
	var table := DataRegistry.get_loot_table(loot_table_id)
	if table == null:
		return {
			"base_id": "",
			"item_level": item_level,
			"rarity": &"normal",
			"affixes": [],
		}

	var base_id := ""
	if not table.base_item_ids.is_empty():
		base_id = table.base_item_ids[rng.randi_range(0, table.base_item_ids.size() - 1)]

	var rarity := _roll_rarity(table)
	return {
		"base_id": base_id,
		"item_level": item_level,
		"rarity": rarity,
		"affixes": _roll_affixes(rarity),
	}

func _roll_rarity(table: LootTableDefinition) -> StringName:
	var roll := rng.randf()
	if roll < table.rare_chance:
		return &"rare"
	if roll < table.rare_chance + table.magic_chance:
		return &"magic"
	return &"normal"

func _roll_affixes(rarity: StringName) -> Array:
	if rarity == &"normal":
		return []
	if rarity == &"magic":
		return ["+life"]
	return ["+life", "+resistance"]
