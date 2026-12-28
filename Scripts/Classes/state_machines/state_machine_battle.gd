class_name SMBattle
extends RefCounted

var battle_service        : BattleService
var battle_turns          : SMBattleTurns
var initiative            : InitiativeService
var controller_characters : AllCharactersController
var controller_heroes     : AllHeroesController
var events                : BattleEvents
var camera_state_machine  : SMBattleCamera
var timers_provider       : TimersProvider
var global_battle_configs : RunConfigsBattle

var current_state         : StatesBattle

static func get_dependencies() -> Array:
	return [
				BattleService,
				SMBattleTurns,
				InitiativeService,
				AllCharactersController,
				AllHeroesController,
				BattleEvents,
				SMBattleCamera,
				TimersProvider,
				RunConfigsBattle,
		]

func _init(
			main_battle_service       : BattleService,
			turns_sm                  : SMBattleTurns,
			initiative_service        : InitiativeService,
			all_characters_controller : AllCharactersController,
			all_heroes_controller     : AllHeroesController,
			events_system             : BattleEvents,
			camera_sm                 : SMBattleCamera,
			timers                    : TimersProvider,
			configs                   : RunConfigsBattle,
	) -> void:
	battle_service        = main_battle_service 
	battle_turns          = turns_sm 
	initiative            = initiative_service
	controller_characters = all_characters_controller
	controller_heroes     = all_heroes_controller
	events                = events_system
	camera_state_machine  = camera_sm
	timers_provider       = timers
	global_battle_configs = configs
	pass


func change_state(new_state : StatesBattle) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass

func StartBattle() -> void:
	change_state(StatesBattle.StartBattle.new(self))
	pass

func Battle()      -> void:
	change_state(StatesBattle.Battle.new(self))
	pass

func Victory()     -> void:
	change_state(StatesBattle.Victory.new(self))
	pass

func Defeat()        -> void:
	change_state(StatesBattle.Defeat.new(self))
	pass
