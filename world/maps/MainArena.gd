extends Node2D

@onready var player: Player = $Player
@onready var hud: HudController = $HUD

func _ready() -> void:
	Game.bootstrap_world(self)
	hud.bind_resources(player.resources)
