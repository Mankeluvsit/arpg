extends Node

const SKILLS_DIR := "res://data/skills"
const MONSTERS_DIR := "res://data/monsters"
const ITEMS_DIR := "res://data/items"

const SKILL_SCRIPT := preload("res://data/definitions/SkillDefinition.gd")
const MONSTER_SCRIPT := preload("res://data/definitions/MonsterDefinition.gd")
const ITEM_SCRIPT := preload("res://data/definitions/ItemBaseDefinition.gd")

var skills: Dictionary = {}
var monsters: Dictionary = {}
var items: Dictionary = {}

func load_all_data() -> void:
	skills = _load_definitions(SKILLS_DIR, SKILL_SCRIPT)
	monsters = _load_definitions(MONSTERS_DIR, MONSTER_SCRIPT)
	items = _load_definitions(ITEMS_DIR, ITEM_SCRIPT)

func get_skill(skill_id: StringName) -> SkillDefinition:
	return skills.get(skill_id)

func get_monster(monster_id: StringName) -> MonsterDefinition:
	return monsters.get(monster_id)

func get_item(item_id: StringName) -> ItemBaseDefinition:
	return items.get(item_id)

func _load_definitions(dir_path: String, expected_script: Script) -> Dictionary:
	var by_id: Dictionary = {}
	var dir := DirAccess.open(dir_path)
	if dir == null:
		push_warning("Missing data directory: %s" % dir_path)
		return by_id

	dir.list_dir_begin()
	var name := dir.get_next()
	while name != "":
		if not dir.current_is_dir() and name.ends_with(".tres"):
			var full_path := "%s/%s" % [dir_path, name]
			var resource := load(full_path)
			if resource != null and resource is Resource and resource.get_script() == expected_script and resource.id != &"":
				by_id[resource.id] = resource
			else:
				push_warning("Invalid definition at %s" % full_path)
		name = dir.get_next()
	dir.list_dir_end()

	return by_id
