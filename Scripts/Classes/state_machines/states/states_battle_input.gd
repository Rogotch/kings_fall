@abstract
class_name StatesBattleInput
extends RefCounted

var input_service    : InputListener
var move_system      : BattleMoveSystem
var displayer        : MapDisplayer
var input_sm         : SMBattleInput

var input_action     : InputAction

var cells_displayer  : CellsDrawer:
	set(value):
		return
	get:
		return displayer.cells_displayer

var field_displayer : FieldDrawer:
	set(value):
		return
	get:
		return displayer.field_displayer

var events          : BattleEvents:
	set(value):
		return
	get:
		return input_sm.events

func _init(
		_input_sm      : SMBattleInput,
		_input_service : InputListener,
		_move_system   : BattleMoveSystem,
		_displayer     : MapDisplayer
	) -> void:
	input_sm      = _input_sm
	input_service = _input_service
	move_system   = _move_system
	displayer     = _displayer
	pass

func Enter()  -> void:
	set_action()
	connect_action()
	pass

func Exit()   -> void:
	disconnect_action()
	displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.CHARACTER_SELECTION)
	pass

func set_action        ()                              -> void:
	pass

func connect_action    ()                              -> void:
	pass

func disconnect_action ()                              -> void:
	pass

func action_activated  ()                              -> void:
	pass

func action_canceled   ()                              -> void:
	pass

func focus_cell        (cell : Vector2i)               -> void:
	pass

func unfocus_cell      (cell : Vector2i)               -> void:
	pass

func select_cell       (cell : Vector2i)               -> void:
	pass

func focus_character   (new_character : BaseCharacter) -> void:
	pass

func unfocus_character (new_character : BaseCharacter) -> void:
	pass

func select_character  (new_character : BaseCharacter) -> void:
	pass

# No Input
class NoInput                    extends StatesBattleInput:
	#func _init() -> void:
		#pass
	func Enter() -> void:
		super.Enter()
		cells_displayer.ClearDrawingCells()
		pass
	pass

# Focus
class InputFocus                 extends StatesBattleInput:
	var focus_cell_action : InputAction.IAFocusCell:
		set(value):
			return
		get:
			return input_action as InputAction.IAFocusCell
	
	func set_action() -> void:
		input_action = input_service.FocusCell()
		pass
	
	func connect_action()    -> void:
		super.connect_action()
		focus_cell_action.cell_focused  .connect(focus_cell)
		focus_cell_action.cell_unfocused.connect(unfocus_cell)
		pass
	
	func disconnect_action() -> void:
		super.disconnect_action()
		focus_cell_action.cell_focused  .disconnect(focus_cell)
		focus_cell_action.cell_unfocused.disconnect(unfocus_cell)
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.NONE, Array([cell], TYPE_VECTOR2I, "", null))
		pass
	pass

# Focus
class InputCharacterFocus        extends InputFocus:
	var character       : BaseCharacter
	
	var state_machine  : SMCharacter:
		set(value):
			return
		get:
			return character.controller.state_machine
	
	func _init(
			_input_sm          : SMBattleInput,
			_input_service     : InputListener,
			_move_system       : BattleMoveSystem,
			_displayer         : MapDisplayer,
			selected_character : BaseCharacter
		) -> void:
		super._init(_input_sm, _input_service, _move_system, _displayer)
		SetCharacter(selected_character)
		pass
	
	func Enter()  -> void:
		super.Enter()
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.CHARACTER_SELECTION, [character.GetPosition()])
		pass
	
	func SetCharacter      (new_character : BaseCharacter) -> void:
		character = new_character
		pass
	pass

# Select Cell Single
class InputSelectCellSingle      extends InputCharacterFocus:
	var skills_manager  : SkillsManager:
		set(value):
			return
		get:
			return character.skills_manager
			
	var select_cell_action : InputAction.IASelectCell:
		set(value):
			return
		get:
			return input_action as InputAction.IASelectCell
	
	func set_action() -> void:
		input_action = input_service.SelectCell()
		pass
	
	func connect_action()    -> void:
		super.connect_action()
		input_action.activated    .connect(action_activated)
		input_action.canceled     .connect(action_canceled)
		input_action.cell_selected.connect(select_cell)
		pass
	
	func disconnect_action() -> void:
		super.disconnect_action()
		input_action.activated    .disconnect(action_activated)
		input_action.canceled     .disconnect(action_canceled)
		input_action.cell_selected.disconnect(select_cell)
		pass
	
	func can_use_skill(skill : WarpedSkillCharacter, on_cell : Vector2i) -> bool:
		return skill != null && skill.CanUse(on_cell)
		pass
	
	func can_move_to_cell(to_cell : Vector2i) -> bool:
		return move_system.IsCellFree(to_cell) && move_system.CanMoveToPoint(character.move_service.map_position, to_cell)
		pass
	
	func show_potential_targets(skill : WarpedSkill) -> void:
		var attack_area : Array[Vector2i]
		if  skill != null:
			var context : SkillContext = skill.FocusCell(character.move_service.map_position)
			attack_area = skill.GetPotentialTargets(context)
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_POTENTIAL, attack_area)
		pass
	pass

# Select Cell Single - Base (Move and attack)
class InputSelectCellSingleBase  extends InputSelectCellSingle:
	#var move_area : Array[Vector2i]
	var base_skill_context : SkillContext
	
	func Enter()  -> void:
		super.Enter()
		show_potential_targets(skills_manager.base_skill)
		show_move_area()
		focus_cell(input_service.focused_cell)
		pass
	
	func Exit()   -> void:
		super.Exit()
		skills_manager.base_skill.EndFocus()
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.MOVE_ZONE)
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		if   can_use_skill(skills_manager.base_skill, cell):
			base_skill_context = skills_manager.base_skill.FocusCell(cell)
			#var context : SkillContext = skills_manager.base_skill.FocusCell(cell)
			#cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS,    base_skill_context.focused_cells)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED, base_skill_context.affected_cells)
		
		elif can_move_to_cell(cell):
			if  skills_manager.base_skill != null:
				skills_manager.base_skill.EndFocus()
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.MOVE, Array([cell], TYPE_VECTOR2I, "", null))
		
		else:
			super.focus_cell(cell)
		pass
	
	func show_move_area() -> void:
		var move_area : Array[Vector2i] = character.move_service.get_aviable_move_cells()
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.MOVE_ZONE, move_area)
		pass
	
	func unfocus_cell(cell : Vector2i) -> void:
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.NONE)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.MOVE)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED)
		pass
	
	func select_cell(cell : Vector2i) -> void:
		if can_use_skill(skills_manager.base_skill, cell):
			state_machine.Attack(skills_manager.base_skill, cell)
		if can_move_to_cell(cell):
			state_machine.Move(cell)
		unfocus_cell(cell)
		pass
	pass

# Select Cell Single - Skill
class InputSelectCellSingleSkill extends InputSelectCellSingle:
	var skill         : WarpedSkill
	var skill_context : SkillContext
	
	func _init(
			_input_sm          : SMBattleInput,
			_input_service     : InputListener,
			_move_system       : BattleMoveSystem,
			_displayer         : MapDisplayer,
			selected_character : BaseCharacter,
			selected_skill     : WarpedSkill,
		) -> void:
		super._init(_input_sm, _input_service, _move_system, _displayer, selected_character)
		skill = selected_skill
		pass
	
	func Enter()  -> void:
		super.Enter()
		skill_context = skill.FocusCell(character.move_service.map_position)
		#show_potential_targets(skill)
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_RANGE, skill.GetRangeCells(skill_context))
		pass
	
	func Exit()   -> void:
		super.Exit()
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_RANGE)
		skill.EndFocus()
		pass
	
	func action_canceled() -> void:
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED)
		events.cancel.emit()
		skill.EndFocus()
		input_sm.SelectCellSingleBase(character)
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		if  can_use_skill(skill, cell):
			skill_context = skill.FocusCell(cell)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS,        skill_context.focused_cells)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED,     skill_context.affected_cells)
		pass
	
	func select_cell(cell : Vector2i) -> void:
		if can_use_skill(skill, cell):
			events.skill_used.emit(skill.skill.tag)
			events.skill_used_index.emit(skills_manager.skills.find(skill))
			state_machine.Attack(skill, cell)
		unfocus_cell(cell)
		pass
	
	func unfocus_cell(cell : Vector2i) -> void:
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED)
		pass
	pass

# Select Cell Multi
class InputSelectCellMulti       extends StatesBattleInput:
	pass
