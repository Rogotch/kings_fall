class_name BattleService
extends RefCounted

var squad_player : SquadData
var squad_enemy  : SquadData
var victory_conditions : Array[BattleEndConditions]
var loosing_conditions : Array[BattleEndConditions]

static func get_dependencies() -> Array:
	return 	[
			]

func _init(
		) -> void:
	pass
	
func check_victory() -> bool:
	for condition in victory_conditions:
		if condition.Check():
			return true
	return false
	pass
