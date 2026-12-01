@icon("uid://dj4jpafcjup8j")
extends Node

# Scenes
#const BATTLE_SCENE    := preload("uid://bpq23qr58akpv")
const INTERFACE_HUB   := preload("uid://bqieswrcfkjf7")

@export var run_context : ContextGameRun
# По сути тестовое получение ноды
@export var run_configs : RunConfigsNode
@export var battle_parameters : BattleParameters

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	run_context.container.inject(battle_parameters)
	InitUIScene()
	InitBattleScene()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func InitBattleScene() -> void:
	battle_parameters.RunBattle(run_context)
	#var new_scene := BATTLE_SCENE.instantiate()
	#run_context.add_child(new_scene)
	pass

func InitUIScene() -> void:
	var new_scene := INTERFACE_HUB.instantiate()
	run_context.add_child(new_scene)
	pass
