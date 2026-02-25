extends Node2D

const PLAYER_SCENE := preload("res://entities/player/Player.tscn")
const MONSTER_SCENE := preload("res://entities/monsters/Monster.tscn")
const HUD_SCENE := preload("res://ui/hud/scenes/Hud.tscn")

func _ready() -> void:
	Game.bootstrap_world(self)
	_spawn_demo_encounter()

func _spawn_demo_encounter() -> void:
	var player := PLAYER_SCENE.instantiate()
	player.position = Vector2(240, 180)
	add_child(player)

	var monster := MONSTER_SCENE.instantiate()
	monster.position = Vector2(420, 220)
	add_child(monster)

	var hud := HUD_SCENE.instantiate()
	add_child(hud)
	hud.bind_entity(player)
