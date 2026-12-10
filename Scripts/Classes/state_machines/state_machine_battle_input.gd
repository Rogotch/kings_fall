class_name SMBattleInput
extends    RefCounted

var last_input_state      : StatesBattleInput
var current_state         : StatesBattleInput

var input_service         : InputListener
var move_system           : BattleMoveSystem
var displayer             : MapDisplayer
var events                : BattleEvents
var camera_sm             : SMBattleCamera

static func get_dependencies() -> Array:
	return [
			InputListener,
			BattleMoveSystem,
			MapDisplayer,
			BattleEvents,
			SMBattleCamera,
		]

func _init(
		_input_service : InputListener,
		_move_system   : BattleMoveSystem,
		_displayer     : MapDisplayer,
		_events        : BattleEvents,
		camera_state_m : SMBattleCamera,
	) -> void:
	input_service = _input_service
	move_system   = _move_system
	displayer     = _displayer
	events        = _events
	camera_sm     = camera_state_m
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

func CharacterFocus(character : BaseCharacter) -> void:
	change_current_input(StatesBattleInput.InputCharacterFocus      .new(self, character))
	pass

#func SelectCellSingle() -> void:
	#change_current_input(StatesBattleInput.InputSelectCellSingle.new(input_service, move_system, displayer))
	#pass

func SelectCellSingleBase(character : BaseCharacter) -> void:
	change_current_input(StatesBattleInput.InputSelectCellSingleBase.new(self, character))
	pass

func SelectCellSingleSkill(character : BaseCharacter, skill : WarpedSkill) -> void:
	change_current_input(StatesBattleInput.InputSelectCellSingleSkill.new(self, character, skill))
	pass

#func SelectCellMulti() -> void:
	#pass
