class_name SMBattleInput
extends    RefCounted

var last_input_state      : StatesBattleInput
var current_state         : StatesBattleInput

var input_service : InputListener
var move_system   : BattleMoveSystem
var displayer     : MapDisplayer
var events        : BattleEvents
var camera_sm     : SMBattleCamera
var heroes        : AllHeroesController

static func get_dependencies() -> Array:
	return [
			InputListener,
			BattleMoveSystem,
			MapDisplayer,
			BattleEvents,
			SMBattleCamera,
			AllHeroesController,
		]

func _init(
		_input_service     : InputListener,
		_move_system       : BattleMoveSystem,
		_displayer         : MapDisplayer,
		_events            : BattleEvents,
		camera_state_m     : SMBattleCamera,
		heroes_controllers : AllHeroesController,
	) -> void:
	input_service = _input_service
	move_system   = _move_system
	displayer     = _displayer
	events        = _events
	camera_sm     = camera_state_m
	heroes        = heroes_controllers
	pass

func change_current_input(new_input_state : StatesBattleInput) -> void:
	if  current_state != new_input_state && current_state != null:
		current_state.Exit()
	last_input_state = current_state
	current_state    = new_input_state
	if  current_state != null:
		current_state.Enter()
	pass

func RefocusCell() -> void:
	input_service.RefocusCell()
	pass

func SetLatestState() -> void:
	change_current_input(last_input_state)
	pass

func LockInput() -> void:
	change_current_input(StatesBattleInput.NoInput                  .new(self))
	pass

func Focus() -> void:
	change_current_input(StatesBattleInput.InputFocus               .new(self))
	pass

func TurnInput(character : BaseCharacter) -> void:
	push_warning("TurnInput")
	var hero : BattleControllerHero = heroes.hero_player
	change_current_input(StatesBattleInput.TurnInput                .new(self, character, hero))
	pass

func Base() -> void:
	if current_state is not StatesBattleInput.TurnInput:
		push_warning("Not TurnInput Action")
		return
	(current_state as StatesBattleInput.TurnInput).Base()
	pass

func SelectSkillCharacter(skill : WarpedSkillCharacter) -> void:
	if current_state is not StatesBattleInput.TurnInput:
		push_warning("Not TurnInput Action")
		return
	(current_state as StatesBattleInput.TurnInput).SkillCharacter(skill)
	pass

func SelectSkillHero(skill : WarpedSkillHero) -> void:
	if current_state is not StatesBattleInput.TurnInput:
		push_warning("Not TurnInput Action")
		return
	(current_state as StatesBattleInput.TurnInput).SkillHero(skill)
	pass

#func CharacterFocus(character : BaseCharacter) -> void:
#	change_current_input(StatesBattleInput.InputCharacterFocus      .new(self, character))
#	pass
#
#func SelectCellSingleBase(character : BaseCharacter) -> void:
#	change_current_input(StatesBattleInput.ISCSingleBaseCharacter   .new(self, character))
#	pass
#
#func SelectCellSingleSkill(character : BaseCharacter, skill : WarpedSkill) -> void:
#	change_current_input(StatesBattleInput.ISCSingleSkillCharacter  .new(self, character, skill))
#	pass

#func Cancel() -> void:
#	pass
#func SelectCellMulti() -> void:
	#pass
