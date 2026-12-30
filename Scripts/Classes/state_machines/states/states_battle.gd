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
	get():      return battle_controller.global_battle_configs

func _init(
		battle_sm : SMBattle
	) -> void:
	battle_controller = battle_sm
	pass

func Enter() -> void:
	connect_signals()
	pass

func Exit() -> void:
	disconnect_signals()
	pass

func connect_signals() -> void:
	pass

func disconnect_signals() -> void:
	pass

# TODO Start Battle
class StartBattle   extends StatesBattle:
	func Enter() -> void:
		super.Enter()
		battle_service.InjectAllConditions()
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
		super.Exit()
		events.battle_started.emit()
		pass
	pass

# TODO Battle
class Battle        extends StatesBattle:
	func Enter() -> void:
		super.Enter()
		battle_turns.NewRound()
		pass
	
	func connect_signals() -> void:
		controller_characters.character_died.connect(check_conditions)
		pass

	func disconnect_signals() -> void:
		controller_characters.character_died.disconnect(check_conditions)
		pass

	func check_conditions() -> void:
		var victory : bool = battle_service.CheckVictory()
		var loosing : bool = battle_service.CheckDefeat()
		if victory:
			battle_controller.Victory()
		if loosing:
			battle_controller.Defeat()
		pass
	pass

# TODO Victory
class Victory       extends StatesBattle:
	func Enter() -> void:
		super.Enter()
		battle_turns.input_sm.LockInput()
		events.battle_winned.emit()
		pass
	pass

# TODO Lose
class Defeat        extends StatesBattle:
	func Enter() -> void:
		super.Enter()
		battle_turns.input_sm.LockInput()
		events.battle_losed.emit()
		pass
	pass
