@abstract
class_name StatesBattle
extends RefCounted

var battle_controller     : SMBattle

var battle_service        : BattleService:
	set(value): return null
	get():      return battle_controller.battle_service

var battle_turns          : SMBattleTurns:
	set(value): return null
	get():      return battle_controller.battle_turns

var initiative            : InitiativeService:
	set(value): return null
	get():      return battle_controller.initiative

var controller_characters : AllCharactersController:
	set(value): return null
	get():      return battle_controller.controller_characters

var controller_heroes     : AllHeroesController:
	set(value): return null
	get():      return battle_controller.controller_heroes

var  events               : BattleEvents:
	set(value): return
	get():      return battle_controller.events

var  camera_state_machine : SMBattleCamera:
	set(value): return
	get():      return battle_controller.camera_state_machine

var  timers_provider      : TimersProvider:
	set(value): return
	get():      return battle_controller.timers_provider

var  configs              : RunConfigsBattle:
	set(value): return
	get():      return battle_controller.battle_configs

func _init(
		battle_sm : SMBattle
	) -> void:
	battle_controller = battle_sm
	pass

func Enter() -> void:
	pass

func Exit() -> void:
	pass

# TODO Start Battle
class StartBattle   extends StatesBattle:
	func Enter() -> void:
		camera_state_machine.BattleStart()
		battle_turns.input_sm.LockInput()
		controller_characters.SpawnSquadsByParams()
		controller_heroes.CreateHeroes()
		initiative.BaseSetUpCharactrers(controller_characters.characters_all)
		initiative.UpdateInitiative()
		timers_provider.GetTimer(configs.battle_timer_start_battle).timeout.connect(start)
		pass
	
	func start() -> void:
		battle_controller.Battle()
		pass
	
	func Exit() -> void:
		events.battle_started.emit()
		pass
	pass

# TODO Battle
class Battle        extends StatesBattle:
	func Enter() -> void:
		battle_turns.NewRound()
		pass
	
	func check_conditions() -> void:
		battle_service
		pass
	pass

# TODO Victory
class Victory       extends StatesBattle:
	func Enter() -> void:
		events.battle_winned.emit()
		pass
	pass

# TODO Lose
class Lose          extends StatesBattle:
	func Enter() -> void:
		events.battle_losed.emit()
		pass
	pass
