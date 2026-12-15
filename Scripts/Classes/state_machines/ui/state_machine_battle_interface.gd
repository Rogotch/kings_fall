class_name SMBattleInterface
extends RefCounted


var current_state : StatesBattleInterface
var scene_pathes  : ScenePathesBattleInterface

var bridge          : DataBridgeBattle
var events          : BattleEvents
var ui_configs      : RunConfigsUI

static func get_dependencies() -> Array:
	return [
			ScenePathesBattleInterface,
			DataBridgeBattle,
			BattleEvents,
			RunConfigsUI,
		]

func _init(
		_scene_pathes : ScenePathesBattleInterface,
		s_bridge : DataBridgeBattle,
		b_events : BattleEvents,
		configs  : RunConfigsUI,
	) -> void:
	bridge     = s_bridge
	events     = b_events
	ui_configs = configs
	scene_pathes = _scene_pathes
	
	events.character_turn.connect(CharacterTurn)
	events.player_turn_ended.connect(Hide)
	events.round_changed.connect(NewRound)
	scene_pathes.end_turn_button.pressed.connect(bridge.EndTurn)
	pass

func change_state(new_state : StatesBattleInterface) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func SetUp() -> void:
	var new_state : StatesBattleInterface.SetUp       = StatesBattleInterface.SetUp.new(self)
	change_state(new_state)
	pass

func NewRound(num : int) -> void:
	var new_state : StatesBattleInterface.NewRound = StatesBattleInterface.NewRound.new(self, num)
	change_state(new_state)
	pass

func CharacterTurn(character : BaseCharacter) -> void:
	if character.controller.is_player:
		PlayerTurn(character)
	else:
		Hide()
	pass

func PlayerTurn(character : BaseCharacter) -> void:
	var new_state : StatesBattleInterface.PlayerTurn = StatesBattleInterface.PlayerTurn.new(self, character)
	change_state(new_state)
	pass

func Hide() -> void:
	var new_state : StatesBattleInterface.Hidden      = StatesBattleInterface.Hidden.new(self)
	change_state(new_state)
	pass
