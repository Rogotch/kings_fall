@tool
## Параметры битвы, которые можно передавть в триггеры, события и прочее, чтобы определять, какой будет битва
class_name BattleParameters 
extends Resource

@export_file("*.tscn") var scene_path : String
@export var enemy              : SquadData
@export var player             : SquadData
@export var victory_conditions : Array[BattleEndConditions]
@export var defeat_conditions  : Array[BattleEndConditions]
## Список условий из базовых, которые будут проигнорированы
@export var base_conditions_exclusions : Array[BattleEndConditions.CONDITIONS_TYPES]
#@export_tool_button("Update")
#var update_inspector : Callable =  notify_property_list_changed


var battle    : BattleService
var preloader : PreloaderService
var configs   : RunConfigsBattle


#func _get_property_list() -> Array[Dictionary]:
#	var properties : Array[Dictionary]
#	properties.append({
#			"name" : "base_conditions_exclusions",
#			"type" : TYPE_ARRAY,
#			"usage": PROPERTY_USAGE_STORAGE + PROPERTY_USAGE_EDITOR,
#			"hint" : PROPERTY_HINT_TYPE_STRING,
#			"hint_string": "%d/%d:%s" % [TYPE_STRING, PROPERTY_HINT_ENUM, "ONE,TWO,THREE"],
#	},)
#	return properties
#	pass


#func set_base_conditions_exclusions(new_conditions : Array[String]) -> void:
#	base_conditions_exclusions = new_conditions
#	pass

static func get_inject_dependencies() -> Array:
	return [
			BattleService,
			PreloaderService,
			RunConfigsBattle,
		]

func inject_dependencies(
		battle_service    : BattleService,
		preloader_service : PreloaderService,
		battle_configs    : RunConfigsBattle,
	) -> void:
	battle    = battle_service
	preloader = preloader_service
	configs   = battle_configs
	pass

func RunBattle(parent_node : Node) -> void:
	set_squads()
	set_end_battle_conditions()
	#SetBaseConditionsVictory
	#SetBaseConditionsDefeat
	#battle.SetBaseConditionsDefeat(configs.)
	#TODO add change scenes services
	preloader.AddToLoadingQueue(scene_path)
	preloader.AddToLoadingQueueBanch(enemy.GetLoadingPathes())
	preloader.AddToLoadingQueueBanch(player.GetLoadingPathes())
	if preloader.IsLoaded(scene_path):
		var scene : PackedScene = preloader.GetPreloaded(scene_path)
		change_scene_to(parent_node, scene)
	#TODO add loading screen
	else:
		change_scene_to(parent_node, await preloader.WaitLoading(scene_path))
	pass

func set_squads() -> void:
	battle.SetEnemySquad(enemy)
	battle.SetPlayerSquad(player)
	pass

func set_end_battle_conditions() -> void:
	battle.SetSpecificConditionsVictory(victory_conditions)
	battle.SetSpecificConditionsDefeat(defeat_conditions)
	battle.SetBaseConditionsDefeat(configs.GetConditionsBattleDefeat(base_conditions_exclusions))
	battle.SetBaseConditionsVictory(configs.GetConditionsBattleVictory(base_conditions_exclusions))
	pass

func change_scene_to(to_node : Node, scene : PackedScene) -> void:
	to_node.add_child(scene.instantiate())
	pass
