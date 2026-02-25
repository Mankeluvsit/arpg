extends Entity
class_name BasicMonster

@export var monster_id: StringName = &"basic_zombie"
@onready var movement: MovementComponent = $MovementComponent
@onready var skills: SkillComponent = $SkillComponent
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

var _attack_range: float = 44.0

func _ready() -> void:
	super._ready()
	add_to_group("enemies")
	_apply_definition()

func _physics_process(_delta: float) -> void:
	var player := _find_player()
	if player == null:
		velocity = Vector2.ZERO
		move_and_slide()
		anim_sprite.play(&"idle")
		return

	var to_player := player.global_position - global_position
	if to_player.length() <= _attack_range:
		velocity = Vector2.ZERO
		var selected_skill: StringName = &"heavy_strike" if skills.equipped_skills.has(&"heavy_strike") else &"basic_attack"
		skills.cast(selected_skill, player)
		anim_sprite.play(&"attack")
	else:
		velocity = movement.compute_velocity(to_player.normalized())
		anim_sprite.play(&"run")
	move_and_slide()

func _apply_definition() -> void:
	var definition := DataRegistry.get_monster(monster_id)
	if definition == null:
		return
	resources.max_life = definition.base_life
	resources.current_life = definition.base_life
	resources.resist_profile_id = definition.resist_profile_id
	combat.base_attack_damage = definition.base_damage
	movement.move_speed = definition.move_speed
	skills.equipped_skills = definition.skill_ids

func _find_player() -> Player:
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return null
	return players[0] as Player
