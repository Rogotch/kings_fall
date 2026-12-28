class_name SMCharacter
extends RefCounted

signal state_changed(new_state : StatesBaseCharacter)

var MoveSystem          : BattleMoveSystem
var displayer           : MapDisplayer
var character_owner     : BaseCharacter
var events              : BattleEvents
var all_characters      : AllCharactersController

var current_state       : StatesBaseCharacter

static func get_inject_dependencies() -> Array:
	return [
			BattleMoveSystem,
			MapDisplayer,
			BattleEvents,
			AllCharactersController,
		]

func inject_dependencies(
		move_system     : BattleMoveSystem,
		map_displayer   : MapDisplayer,
		battle_events   : BattleEvents,
		characters_all  : AllCharactersController,
		characters_body : BaseCharacter,
	) -> void:
	MoveSystem      = move_system
	displayer       = map_displayer
	events          = battle_events
	all_characters  = characters_all
	character_owner = characters_body
	character_owner.controller.state_machine = self
	pass

func set_state(new_state : StatesBaseCharacter) -> void:
	if current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	state_changed.emit(current_state)
	pass

func select_cell(cell : Vector2i) -> void:
	if current_state is StatesBaseCharacter.Idle:
		current_state.select_cell(cell)
	pass

func Idle() -> void:
	var state : StatesBaseCharacter.Idle   = StatesBaseCharacter.Idle  .new(self)
	set_state(state)
	pass

func Attack(skill : WarpedSkillCharacter, to_cell : Vector2i) -> void:
	var state : StatesBaseCharacter.Attack = StatesBaseCharacter.Attack.new(self, to_cell, skill)
	set_state(state)
	pass

func Move(to_cell : Vector2i) -> void:
	var state : StatesBaseCharacter.Move   = StatesBaseCharacter.Move  .new(self, to_cell)
	set_state(state)
	pass

func Hurt(damage : DamageContext) -> void:
	var state : StatesBaseCharacter.Hurt   = StatesBaseCharacter.Hurt  .new(self, damage)
	set_state(state)
	pass

func Death() -> void:
	var state : StatesBaseCharacter.Death  = StatesBaseCharacter.Death .new(self)
	set_state(state)
	pass
