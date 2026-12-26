class_name InputListener
extends RefCounted

signal action_changed(new_action : InputAction)
signal start_draging_request

var battle_map              : TileMapLayer
#var displayer              : MapDisplayer
var cells_displayer         : CellsDrawer
var battle_field_parameters : BattleFieldParameters
var configs                 : RunConfigsBattle

var focused_cell            : Vector2i
var focused_character       : BaseCharacter
var input_enabled           : bool = true

var current_input           : InputAction
var hold_checker            : HoldChecker 

static func get_dependencies() -> Array:
	return 	[
				RunConfigsBattle,
				ScenePathesBattle,
				BattleSceneParameters,
				MapDisplayer,
			]

func _init(
		battle_configs : RunConfigsBattle,
		pathes         : ScenePathesBattle,
		parameters     : BattleSceneParameters,
		map_displayer  : MapDisplayer,
		) -> void:
	battle_map              = pathes.main_map
	battle_field_parameters = parameters.battle_field_parameters
	#displayer       = map_displayer
	cells_displayer         = map_displayer.cells_displayer
	configs                 = battle_configs
	
	hold_checker = HoldChecker.new()
	hold_checker.SetUp(battle_configs.camera_drag_hold_timer, battle_configs.camera_drag_activation_length)
	hold_checker.activated.connect(holded_activate)
	pass

func physics_tick(delta: float) -> void:
	if  hold_checker.active:
		hold_checker.Tick(delta)
	pass

func recive_input(event : InputEvent) -> void:
	pass

#region Cells focus
func RefocusCell() -> void:
	if is_can_refocus_cell():
		focus_cell(focused_cell)
	pass

func is_can_refocus_cell() -> bool:
	return true
	pass
#func get_raw_focused_cell() -> Vector2i:
	#return Vector2i.ZERO
	#pass

func focus_cell(cell : Vector2i) -> void:
	if  current_input != null && current_input is InputAction.IAFocusCell:
		(current_input as InputAction.IAFocusCell).FocusCell(cell)
	pass

func unfocus_cell() -> void:
	if  current_input != null && current_input is InputAction.IAFocusCell:
		(current_input as InputAction.IAFocusCell).UnfocusCell()
	pass

func FocusCell() -> InputAction.IAFocusCell:
	return change_action(InputAction.IAFocusCell.new(self))
	pass

func SelectCell() -> InputAction.IASelectCell:
	return change_action(InputAction.IASelectCell.new(self))
	pass

func Drag() -> InputAction.IADrag:
	return change_action(InputAction.IADrag.new(self))
	pass
#endregion

#region CHracter focus
func FocusCharacter(character : BaseCharacter) -> void:
	if focused_character != character:
		UnfocusCharacter(focused_character)
	focused_character = character
	if  focused_character != null and focused_character.parameters.IsAlive():
		focus_cell(focused_character.move_service.map_position)
	pass

func UnfocusCharacter(character : BaseCharacter) -> void:
	if focused_character == character:
		focused_character = null
	pass
#endregion

func change_action(new_action : InputAction) -> InputAction:
	if current_input != null && current_input != new_action:
		current_input.Exit()
	current_input = new_action
	action_changed.emit(current_input)
	current_input.Enter()
	RefocusCell()
	return current_input
	pass

func select_cell() -> void:
	if !input_enabled || current_input == null:
		return
	#cell_selected.emit(focused_cell)
	current_input.Activate()
	pass

func cancel() -> void:
	if !input_enabled || current_input == null:
		return
	current_input.Cancel()
	pass

#region Drag hold
func start_hold() -> void:
	hold_checker.Start()
	pass

func stop_hold() -> void:
	hold_checker.Stop()
	if  current_input is InputAction.IADrag:
		current_input.StopDrag()
	pass

func holded_activate() -> void:
	start_draging_request.emit()
	pass

func drag_add_relative(relative : Vector2) -> void:
	if  hold_checker.active:
		hold_checker.drag_add_relative(relative)
	pass

class HoldChecker:
	signal activated
	var relative_summ     : Vector2
	var activation_length : float
	var hold_time         : float
	var remaining_time    : float
	var active            : bool
	
	func SetUp(
			time              : float,
			activation_border : float,
		) -> void:
		hold_time         = time
		remaining_time    = time
		activation_length = activation_border
		pass
	
	func reset() -> void:
		relative_summ  = Vector2.ZERO
		remaining_time = hold_time
		pass
	
	func Start() -> void:
		reset()
		active = true
		pass
	
	func Stop() -> void:
		reset()
		active = false
		pass
	
	func Tick(delta : float) -> void:
		if  remaining_time > 0:
			remaining_time -= delta
		if  remaining_time <= 0:
			activation_check()
		pass
	
	func drag_add_relative(relative : Vector2) -> void:
		relative_summ += relative
		if  relative_summ.length() > activation_length:
			activation_check()
		pass
	
	func activation_check() -> void:
		if remaining_time <= 0 && relative_summ.length() > activation_length:
			activated.emit()
			Stop()
		pass
	pass
#endregion
