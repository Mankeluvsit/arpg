extends Node

var world_root: Node
var damage_resolver: DamageResolver
var skill_executor: SkillExecutor
var loot_generator: LootGenerator
var entities_by_id: Dictionary = {}

func _ready() -> void:
	DataRegistry.load_all_data()
	damage_resolver = DamageResolver.new()
	skill_executor = SkillExecutor.new()
	loot_generator = LootGenerator.new(1337)
	add_child(damage_resolver)
	add_child(skill_executor)
	skill_executor.setup(damage_resolver)
	EventBus.damage_committed.connect(_on_damage_committed)

func bootstrap_world(root: Node) -> void:
	world_root = root
	print("ARPG scaffold bootstrapped.")

func register_entity(entity: Entity) -> void:
	entities_by_id[entity.entity_id] = entity

func unregister_entity(entity_id: int) -> void:
	entities_by_id.erase(entity_id)

func _on_damage_committed(result: Dictionary) -> void:
	var target: Entity = entities_by_id.get(result.get("target_id"))
	if target:
		target.apply_damage(result)
