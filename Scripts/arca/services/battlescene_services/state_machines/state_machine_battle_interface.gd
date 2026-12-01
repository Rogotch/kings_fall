class_name SMBattleInterface
extends RefCounted


var current_state : StatesBattleInterface
var scene_pathes  : ScenePathesBattleInterface


static func get_dependencies() -> Array:
	return [
		ScenePathesBattleInterface,
		]

func _init(
		_scene_pathes : ScenePathesBattleInterface,
	) -> void:
	scene_pathes = _scene_pathes
	pass

func change_state(new_state : StatesBattleInterface) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func Hide() -> void:
	var new_state : StatesBattleInterface.Hidden      = StatesBattleInterface.Hidden.new(self)
	change_state(new_state)
	pass

func PlayerTurn() -> void:
	var new_state : StatesBattleInterface.PlayerState = StatesBattleInterface.PlayerState.new(self)
	change_state(new_state)
	pass

func Cancel() -> void:
	var new_state : StatesBattleInterface.Canceled    = StatesBattleInterface.Canceled.new(self)
	change_state(new_state)
	pass
