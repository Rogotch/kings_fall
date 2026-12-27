@abstract
class_name StatesBattleTurn
extends RefCounted

var battle_state_machine  : SMBattleTurns

var  input_state_machine  : SMBattleInput:
	set(value): return
	get():      return battle_state_machine.input_sm

var  initiative           : InitiativeService:
	set(value): return
	get():      return battle_state_machine.initiative

var  events               : BattleEvents:
	set(value): return
	get():      return battle_state_machine.events

var  map_displayer        : MapDisplayer:
	set(value): return
	get():      return battle_state_machine.map_displayer

var  camera_state_machine : SMBattleCamera:
	set(value): return
	get():      return battle_state_machine.camera_state_machine

var  timers_provider      : TimersProvider:
	set(value): return
	get():      return battle_state_machine.timers_provider

var  configs              : RunConfigsBattle:
	set(value): return
	get():      return battle_state_machine.battle_configs

var  heroes               : AllHeroesController:
	set(value): return
	get():      return battle_state_machine.heroes


func _init(
		battle_turns     : SMBattleTurns
	) -> void:
	battle_state_machine = battle_turns
	pass

func Enter() -> void:
	pass

func Exit() -> void:
	pass

func run_next_turn() -> void:
	var first_character : BaseCharacter = initiative.NextCharacter()
	battle_state_machine.StartTurn(first_character)
	pass

class CharacterTurn extends StatesBattleTurn:
	var character : BaseCharacter
	
	func _init(
		battle_turns       : SMBattleTurns,
		selected_character : BaseCharacter
		) -> void:
		super._init(battle_turns)
		character = selected_character
		pass
	pass

# TODO StartTurn
class StartTurn  extends CharacterTurn:
	func Enter() -> void:
		super.Enter()
		camera_state_machine.OnCharacter(character)
		character.controller.StartTurn()
		character.skills_manager.Cooldown()
		battle_state_machine.Turn(character)
		pass
	pass

# TODO Turn
class Turn       extends CharacterTurn:
	func Enter() -> void:
		super.Enter()
		pass
	pass

class PlayerTurn extends Turn:
	var player_state_machine : SMCharacter:
		get:
			return character.controller.state_machine
		set(value):
			return null
		
	func Enter() -> void:
		super.Enter()
		input_state_machine.TurnInput(character)
		player_state_machine.state_changed.connect(character_state_changed)
		events.player_turn_started.emit()
		events.character_turn.emit(character)
		pass
		
	func Exit() -> void:
		super.Exit()
		input_state_machine.Focus()
		player_state_machine.state_changed.disconnect(character_state_changed)
		events.player_turn_ended.emit()
		pass
	
	func character_state_changed(new_state : StatesBaseCharacter) -> void:
		match new_state:
			_ when new_state is StatesBaseCharacter.Idle:
				map_displayer.ClearAllCellsTypes()
				input_state_machine.TurnInput(character)
				input_state_machine.RefocusCell()
			_ when new_state is StatesBaseCharacter.Attack:
				input_state_machine.Focus()
			_ when new_state is StatesBaseCharacter.Move:
				input_state_machine.Focus()
		pass
	
	func focus_move_area() -> void:
		pass
	pass

class EnemyTurn  extends Turn:
	func Enter() -> void:
		super.Enter()
		timers_provider.GetTimer(configs.battle_timer_enemy_turn_delay).timeout.connect(battle_state_machine.EndTurn)
		pass
	pass

# TODO EndTurn
class EndTurn   extends CharacterTurn:
	func Enter() -> void:
		super.Enter()
		character.controller.EndTurn()
		if initiative.HasLefRoundCharacters():
			run_next_turn()
		else:
			battle_state_machine.NewRound()
		pass
	pass

# TODO NewRound
class NewRound  extends StatesBattleTurn:
	func Enter() -> void:
		super.Enter()
		initiative.NewRound()
		heroes.Cooldown()
		events.round_changed.emit(initiative.current_num_round)
		timers_provider.GetTimer(configs.battle_timer_new_round).timeout.connect(run_next_turn)
		pass
	pass
