## Параметры битвы, которые можно передавть в триггеры, события и прочее, чтобы определять, какой будет битва
class_name BattleParameters 
extends Resource

@export_file("*.tscn") var scene_path : String
@export var enemy              : SquadData
@export var player             : SquadData
@export var victory_conditions : Array[BattleEndConditions]
@export var loosing_conditions : Array[BattleEndConditions]

var battle    : BattleService
var preloader : PreloaderService

static func get_inject_dependencies() -> Array:
	return [
			BattleService,
			PreloaderService,
		]

func inject_dependencies(
		battle_service    : BattleService,
		preloader_service : PreloaderService,
	) -> void:
	battle    = battle_service
	preloader = preloader_service
	pass

func RunBattle(parent_node : Node) -> void:
	battle.squad_enemy  = enemy
	battle.squad_player = player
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

func change_scene_to(to_node : Node, scene : PackedScene) -> void:
	to_node.add_child(scene.instantiate())
	pass
