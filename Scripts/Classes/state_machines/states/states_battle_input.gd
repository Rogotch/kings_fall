@abstract
class_name StatesBattleInput
extends RefCounted

var input_sm         : SMBattleInput

var move_system      : BattleMoveSystem:
	set(value):return
	get:       return input_sm.move_system

var displayer        : MapDisplayer:
	set(value):return
	get:       return input_sm.displayer

var input_service    : InputListener:
	set(value):return
	get:       return input_sm.input_service

var cells_displayer  : CellsDrawer:
	set(value):return
	get:       return displayer.cells_displayer

#var field_displayer : FieldDrawer:
#	set(value):return
#	get:       return displayer.field_displayer

var events          : BattleEvents:
	set(value):return
	get:       return input_sm.events

var camera_sm       : SMBattleCamera:
	set(value):return
	get:       return input_sm.camera_sm

var input_action    : InputAction

func _init(
		_input_sm      : SMBattleInput,
	) -> void:
	input_sm      = _input_sm
	pass

func Enter()  -> void:
	input_service_connect()
	set_base_action()
	pass

func Exit()   -> void:
	input_service_disconnect()
	disconnect_action(input_action)
	displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.CHARACTER_SELECTION)
	pass

func input_service_connect() -> void:
	input_service.action_changed.connect(action_changed)
	input_service.start_draging_request.connect(drag_request)
	pass

func input_service_disconnect() -> void:
	input_service.action_changed.disconnect(action_changed)
	input_service.start_draging_request.disconnect(drag_request)
	pass

func drag_request() -> void:
	pass

func set_base_action   ()                              -> void:
	pass

func connect_action    (action : InputAction)          -> void:
	pass

func disconnect_action (action : InputAction)          -> void:
	pass

func action_activated  ()                              -> void:
	pass

func action_canceled   ()                              -> void:
	pass

func action_changed    (new_action : InputAction)      -> void:
	if input_action != null:
		disconnect_action(input_action)
	input_action = new_action
	connect_action(new_action)
	pass

func focus_cell        (cell : Vector2i)               -> void:
	pass

func unfocus_cell      (cell : Vector2i)               -> void:
	pass

# No Input
class NoInput                        extends StatesBattleInput:
	#func _init() -> void:
		#pass
	func Enter() -> void:
		super.Enter()
		cells_displayer.ClearDrawingCells()
		pass
	pass

class TurnInput                      extends StatesBattleInput:
	var character       : BaseCharacter
	var hero            : BattleControllerHero
	
	var skills_manager_hero      : SkillsManagerHero:
		set(value): return
		get:        return hero.skills
	
	var state_machine_hero       : SMHeroActions:
		set(value): return
		get:        return hero.state_machine
	
	var state_machine_character  : SMCharacter:
		set(value): return
		get:        return character.controller.state_machine
	
	var skills_manager_character : SkillsManagerCharacter:
		set(value): return
		get:        return character.skills_manager
	
	var current_input_state : StatesBattleTurnInput
	
	func _init(
			_input_sm          : SMBattleInput,
			selected_character : BaseCharacter,
			active_hero        : BattleControllerHero,
		) -> void:
		super._init(_input_sm)
		character = selected_character
		hero = active_hero
		pass
	
	func Enter() -> void:
		super.Enter()
		Base()
		pass
	
	func Exit() -> void:
		super.Exit()
		current_input_state.Exit()
		pass
	
	func change_state(new_input : StatesBattleTurnInput) -> void:
		if  current_input_state != null:
			current_input_state.Exit()
		current_input_state = new_input
		current_input_state.Enter()
		pass
	
	func connect_action(action : InputAction)    -> void:
		super.connect_action(action)
		action.activated    .connect(action_activated)
		action.canceled     .connect(action_canceled)
		pass
	
	func disconnect_action(action : InputAction) -> void:
		super.disconnect_action(action)
		action.activated    .disconnect(action_activated)
		action.canceled     .disconnect(action_canceled)
		pass
	
	func action_changed    (new_action : InputAction)      -> void:
		super.action_changed(new_action)
		current_input_state.ChangeAction(new_action)
		pass
	
	func action_activated  ()                              -> void:
		current_input_state.Activate()
		pass
	
	func action_canceled   ()                              -> void:
		current_input_state.Cancel()
		pass
	
	func Base() -> void:
		var new_state : StatesBattleTurnInput.Base           = StatesBattleTurnInput.Base.new(self)
		change_state(new_state)
		pass
	
	func SkillCharacter(skill : WarpedSkillCharacter) -> void:
		var new_state : StatesBattleTurnInput.SkillCharacter = StatesBattleTurnInput.SkillCharacter.new(self, skill)
		change_state(new_state)
		pass
	
	func SkillHero(skill : WarpedSkillHero) -> void:
		var new_state : StatesBattleTurnInput.SkillHero      = StatesBattleTurnInput.SkillHero.new(self, skill)
		change_state(new_state)
		pass
	pass

# Focus
class InputFocus                     extends StatesBattleInput:
	var focus_cell_action : InputAction.IAFocusCell:
		set(value): return
		get:        return	null\
							if  (input_action is not InputAction.IAFocusCell)\
							else input_action as     InputAction.IAFocusCell
	
	func set_base_action() -> void:
		input_action = input_service.FocusCell()
		pass
	
	func connect_action(action : InputAction)    -> void:
		super.connect_action(action)
		if  action is InputAction.IAFocusCell:
			action.cell_focused  .connect(focus_cell)
			action.cell_unfocused.connect(unfocus_cell)
		pass
	
	func disconnect_action(action : InputAction) -> void:
		super.disconnect_action(action)
		if  action is InputAction.IAFocusCell:
			action.cell_focused  .disconnect(focus_cell)
			action.cell_unfocused.disconnect(unfocus_cell)
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.NONE, Array([cell], TYPE_VECTOR2I, "", null))
		pass
	pass
