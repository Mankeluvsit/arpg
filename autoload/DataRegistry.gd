extends Node

var skills: Dictionary = {}
var monsters: Dictionary = {}
var items: Dictionary = {}
var resist_profiles: Dictionary = {}
var loot_tables: Dictionary = {}

func load_all_data() -> void:
	skills = _load_resource_dict("res://data/skills", "id")
	monsters = _load_resource_dict("res://data/monsters", "id")
	items = _load_resource_dict("res://data/items", "id")
	resist_profiles = _load_resource_dict("res://data/resist_profiles", "id")
	loot_tables = _load_resource_dict("res://data/loot_tables", "id")

func get_skill(skill_id: StringName) -> SkillDefinition:
	return skills.get(skill_id)

func get_monster(monster_id: StringName) -> MonsterDefinition:
	return monsters.get(monster_id)

func get_item(item_id: StringName) -> ItemBaseDefinition:
	return items.get(item_id)

func get_resist_profile(profile_id: StringName) -> ResistProfileDefinition:
	return resist_profiles.get(profile_id)

func get_loot_table(loot_table_id: StringName) -> LootTableDefinition:
	return loot_tables.get(loot_table_id)

func _load_resource_dict(dir_path: String, key_property: StringName) -> Dictionary:
	var output: Dictionary = {}
	var dir := DirAccess.open(dir_path)
	if dir == null:
		push_warning("Data path missing: %s" % dir_path)
		return output

	dir.list_dir_begin()
	while true:
		var entry := dir.get_next()
		if entry.is_empty():
			break
		if dir.current_is_dir() or not entry.ends_with(".tres"):
			continue

		var path := "%s/%s" % [dir_path, entry]
		var resource := load(path)
		if resource == null or not resource.get(key_property):
			push_warning("Failed to load resource key from: %s" % path)
			continue
		output[resource.get(key_property)] = resource
	dir.list_dir_end()
	return output
