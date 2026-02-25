extends Node
class_name StatsComponent

@export var strength: int = 10
@export var dexterity: int = 10
@export var intelligence: int = 10

func as_dict() -> Dictionary:
	return {
		"strength": strength,
		"dexterity": dexterity,
		"intelligence": intelligence,
	}
