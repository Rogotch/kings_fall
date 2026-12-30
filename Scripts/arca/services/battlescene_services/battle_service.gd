class_name BattleService
extends RefCounted

var squad_player            : SquadData
var squad_enemy             : SquadData
var victory_conditions      : Array[BattleEndConditions]
var victory_conditions_base : Array[BattleEndConditions]
var defeat_conditions       : Array[BattleEndConditions]
var defeat_conditions_base  : Array[BattleEndConditions]

var container : ArcaContainer

static func get_dependencies() -> Array:
	return 	[
			]

func _init(
	) -> void:
	pass
	
static func get_inject_dependencies() -> Array:
	return [
		]

func inject_dependencies(
		_container : ArcaContainer,
	) -> void:
	container = _container
	pass

func CheckVictory() -> bool:
	return check_conditions(victory_conditions, victory_conditions_base)
	pass

func CheckDefeat() -> bool:
	return check_conditions(defeat_conditions, defeat_conditions_base)
	pass

func check_conditions(
		main_conditions : Array[BattleEndConditions],
		base_conditions : Array[BattleEndConditions],
	) -> bool:
	var all_conditions : Array[BattleEndConditions]
	all_conditions.append_array(main_conditions)
	all_conditions.append_array(base_conditions)
	for condition in all_conditions:
		if condition.Check():
			return true
	return false
	pass

func SetBaseConditionsVictory(conditions : Array[BattleEndConditions]) -> void:
	victory_conditions_base = conditions
	pass

func SetBaseConditionsDefeat(conditions : Array[BattleEndConditions])  -> void:
	defeat_conditions_base = conditions
	pass

func SetSpecificConditionsVictory(conditions : Array[BattleEndConditions]) -> void:
	victory_conditions      = conditions
	pass

func SetSpecificConditionsDefeat(conditions : Array[BattleEndConditions]) -> void:
	defeat_conditions      = conditions
	pass

func InjectAllConditions() -> void:
	inject_conditions(victory_conditions_base)
	inject_conditions(defeat_conditions_base)
	inject_conditions(victory_conditions)
	inject_conditions(defeat_conditions)
	pass

func inject_conditions(conditions : Array[BattleEndConditions]) -> void:
	for condition in conditions:
		container.inject(condition)
	pass

func SetEnemySquad(squad : SquadData) -> void:
	squad_enemy = squad
	pass
	
func SetPlayerSquad(squad : SquadData) -> void:
	squad_player = squad
	pass
