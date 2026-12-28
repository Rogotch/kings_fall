@icon("uid://cl0hpcvudyj4a")
class_name RunConfigsBattle
extends Resource

@export_group("Camera settings", "camera_")
@export_subgroup("Camera lerp weight", "camera_lerp_weight_")
@export var camera_lerp_weight_start_battle      : float
@export var camera_lerp_weight_on_character      : float
@export var camera_lerp_weight_aim_ability       : float
## Как долго в секундах нужно держать кнопку, чтобы начать перетаскивать камеру
@export var camera_drag_hold_timer               : float = 0.1
@export var camera_drag_activation_length        : float = 5.0
## При фокусе клетки абилкой, как далеко камера должна уезжать от персонажа. 1 - прямо на клетке, 0 - на персонаже
@export var camera_focus_position                : float = 0.5
@export var camera_start_battle_offset           : Vector2
@export_group("Battle timers", "battle_timer_")
@export var battle_timer_start_battle            : float = 1
@export var battle_timer_new_round               : float = 1
@export var battle_timer_enemy_turn_delay        : float = 1
#@export_group("Battle End Conditions", "condi")
@export var conditions_battle_victory            : Dictionary[BattleEndConditions.CONDITIONS_TYPES, BattleEndConditions]
@export var conditions_battle_defeat             : Dictionary[BattleEndConditions.CONDITIONS_TYPES, BattleEndConditions]

#func GetConditionsBattleVictoryKeys(
#	) -> Array[BattleEndConditions.CONDITIONS_TYPES]:
#	return get_conditions_keys(conditions_battle_victory)
#	pass
#
#func GetConditionsBattleLoosingKeys(
#	) -> Array[BattleEndConditions.CONDITIONS_TYPES]:
#	return get_conditions_keys(conditions_battle_defeat)
#	pass

func GetConditionsBattleVictory(
		exeptions : Array[BattleEndConditions.CONDITIONS_TYPES] = [],
	) -> Array[BattleEndConditions]:
	return get_conditions_arr(conditions_battle_victory, exeptions)
	pass

func GetConditionsBattleDefeat(
		exeptions : Array[BattleEndConditions.CONDITIONS_TYPES] = [],
	) -> Array[BattleEndConditions]:
	return get_conditions_arr(conditions_battle_defeat, exeptions)
	pass

func get_conditions_arr(
		dictionary : Dictionary[BattleEndConditions.CONDITIONS_TYPES, BattleEndConditions],
		exeptions : Array[BattleEndConditions.CONDITIONS_TYPES] = [],
	) -> Array[BattleEndConditions]:
	var final_arr : Array[BattleEndConditions]
	for key in dictionary:
		if exeptions.has(key):
			continue
		final_arr.append(dictionary[key])
	return final_arr
	pass

func get_conditions_keys(
		dictionary : Dictionary[BattleEndConditions.CONDITIONS_TYPES, BattleEndConditions],
	) -> Array[BattleEndConditions.CONDITIONS_TYPES]:
	return Array(dictionary.keys(), TYPE_INT, "", null)
	pass
