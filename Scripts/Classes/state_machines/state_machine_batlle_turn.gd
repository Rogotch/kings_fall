class_name SMBattleTurns
extends RefCounted

var input_sm             : SMBattleInput
var initiative           : InitiativeService
var events               : BattleEvents
var map_displayer        : MapDisplayer
var camera_state_machine : SMBattleCamera
var timers_provider      : TimersProvider
var battle_configs       : RunConfigsBattle
var heroes               : AllHeroesController

var current_state : StatesBattleTurn

static func get_dependencies() -> Array:
	return [
			SMBattleInput,
			InitiativeService,
			BattleEvents,
			MapDisplayer,
			SMBattleCamera,
			TimersProvider,
			RunConfigsBattle,
			AllHeroesController,
		]

func _init(
		input_listener     : SMBattleInput,
		initiative_service : InitiativeService,
		events_system      : BattleEvents,
		_map_displayer     : MapDisplayer,
		camera_controller  : SMBattleCamera,
		timers             : TimersProvider,
		configs            : RunConfigsBattle,
		heroes_controller  : AllHeroesController,
	) -> void:
	input_sm             = input_listener
	initiative           = initiative_service
	events               = events_system
	map_displayer        = _map_displayer
	camera_state_machine = camera_controller
	timers_provider      = timers
	battle_configs       = configs
	heroes               = heroes_controller
	pass

func change_state(new_state : StatesBattleTurn) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func NewTurn() -> void:
	pass

func StartTurn(character : BaseCharacter) -> void:
	var new_turn_state : StatesBattleTurn.StartTurn = StatesBattleTurn.StartTurn.new(self, character)
	change_state(new_turn_state)
	pass

func Turn(character : BaseCharacter) -> void:
	var new_turn_state : StatesBattleTurn.Turn
	if character.controller.is_player:
		new_turn_state = StatesBattleTurn.PlayerTurn.new(self, character)
	else:
		new_turn_state = StatesBattleTurn.EnemyTurn .new(self, character)
	change_state(new_turn_state)
	pass

func EndTurn() -> void:
	var character : BaseCharacter = GetCurrentCharacter()
	var new_turn_state : StatesBattleTurn.EndTurn   = StatesBattleTurn.EndTurn.new(self, character)
	change_state(new_turn_state)
	pass

func NewRound() -> void:
	var new_turn_state : StatesBattleTurn.NewRound  = StatesBattleTurn.NewRound.new(self)
	change_state(new_turn_state)
	pass

func GetCurrentCharacter() -> BaseCharacter:
	if current_state is not StatesBattleTurn.CharacterTurn:
		return null
	return current_state.character
	pass
