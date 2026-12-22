@abstract
class_name StatesBattleTurnInput
extends RefCounted

var parent_state             : StatesBattleInput.TurnInput
var input_sm                 : SMBattleInput

var character                : BaseCharacter:
	set(value): return
	get:        return parent_state.character

var hero                     : BattleControllerHero:
	set(value): return
	get:        return parent_state.hero

#var skills_manager_hero      : SkillsManagerHero:
#	set(value): return
#	get:        return parent_state.hero.skills_manager

var state_machine_hero       : SMHeroActions:
	set(value): return
	get:        return parent_state.hero.state_machine

var state_machine_character  : SMCharacter:
	set(value): return
	get:        return parent_state.character.controller.state_machine

var skills_manager_character : SkillsManagerCharacter:
	set(value): return
	get:        return parent_state.character.skills_manager

var move_system              : BattleMoveSystem:
	set(value): return
	get:        return parent_state.input_sm.move_system

var displayer                : MapDisplayer:
	set(value): return
	get:        return parent_state.input_sm.displayer

var input_service            : InputListener:
	set(value): return
	get:        return parent_state.input_sm.input_service

var cells_displayer          : CellsDrawer:
	set(value): return
	get:        return parent_state.displayer.cells_displayer

var events                  : BattleEvents:
	set(value): return
	get:        return parent_state.input_sm.events

var camera_sm               : SMBattleCamera:
	set(value): return
	get:        return parent_state.input_sm.camera_sm

var input_action            : InputAction

func _init(state : StatesBattleInput.TurnInput) -> void:
	parent_state = state
	pass

func Enter() -> void:
	input_service_connect()
	set_base_action()
	pass

func Exit() -> void:
	input_service_disconnect()
	disconnect_action(input_action)
	displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.CHARACTER_SELECTION)
	pass

func Activate() -> void:
	pass

func Cancel() -> void:
	pass

func ChangeAction(new_action : InputAction) -> void:
	if input_action != null:
		disconnect_action(input_action)
	input_action = new_action
	connect_action(new_action)
	pass

func input_service_connect() -> void:
	input_service.start_draging_request.connect(drag_request)
	pass

func input_service_disconnect() -> void:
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

@abstract
class FocusCell             extends StatesBattleTurnInput:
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
	
	func unfocus_cell      (cell : Vector2i)               -> void:
		pass
	
	func focus_character   (new_character : BaseCharacter) -> void:
		pass
	
	func unfocus_character (new_character : BaseCharacter) -> void:
		pass
	
	pass
@abstract
class SelectCell            extends FocusCell:
	func Enter()  -> void:
		super.Enter()
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.CHARACTER_SELECTION, [character.GetPosition()])
		pass
	pass
@abstract
class SelectCellSingle      extends SelectCell:
	var select_cell_action : InputAction.IASelectCell:
		set(value): return
		get:        return input_action as InputAction.IASelectCell
	
	func set_base_action() -> void:
		input_service.SelectCell()
		pass
	
	func connect_action(action : InputAction)    -> void:
		super.connect_action(action)
		if  action is InputAction.IASelectCell:
			action.cell_selected.connect(select_cell)
		if  action is InputAction.IADrag:
			action.drag_stopped .connect(set_base_action)
			pass
		pass
	
	func disconnect_action(action : InputAction) -> void:
		super.disconnect_action(action)
		if  action is InputAction.IASelectCell:
			action.cell_selected.disconnect(select_cell)
		if  action is InputAction.IADrag:
			action.drag_stopped .disconnect(set_base_action)
			pass
		pass
	
	func show_potential_targets(skill : WarpedSkill, focused_cell : Vector2i) -> void:
		var attack_area : Array[Vector2i]
		if  skill != null:
			var context : SkillContext = skill.FocusCell(focused_cell)
			attack_area = skill.GetPotentialTargets(context)
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_POTENTIAL, attack_area)
		pass
	
	func can_use_skill(skill : WarpedSkill, on_cell : Vector2i) -> bool:
		return skill != null && skill.CanUse(on_cell)
		pass
	
	func can_move_to_cell(to_cell : Vector2i) -> bool:
		return move_system.IsCellFree(to_cell) && move_system.CanMoveToPoint(character.move_service.map_position, to_cell)
		pass
	
	func select_cell       (cell : Vector2i)               -> void:
		pass
	
	func select_character  (new_character : BaseCharacter) -> void:
		pass
	pass
@abstract
class SkillSelect           extends SelectCellSingle:
	var skill         : WarpedSkill
	var skill_context : SkillContext
	
	func _init(
			state          : StatesBattleInput.TurnInput,
			selected_skill : WarpedSkill,
		) -> void:
		super._init(state)
		skill = selected_skill
		pass
	
	func Exit()   -> void:
		super.Exit()
		skill.EndFocus()
		pass
	
	func Cancel() -> void:
		super.Cancel()
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED)
		events.cancel.emit()
		skill.EndFocus()
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		if  can_use_skill(skill, cell):
			skill_context = skill.FocusCell(cell)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS,        skill_context.focused_cells)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED,     skill_context.affected_cells)
		pass
	
	func select_cell(cell : Vector2i) -> void:
		unfocus_cell(cell)
		pass
	
	func unfocus_cell(cell : Vector2i) -> void:
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_FOCUS)
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED)
		pass
	
	func drag_request() -> void:
		camera_sm.Manual()
		pass
	pass

class Base                  extends SelectCellSingle:
	var base_skill_context : SkillContextCharacter
	
	var base_skill : WarpedSkillCharacter:
		set(value): return
		get:        return skills_manager_character.base_skill
	
	
	func Enter()  -> void:
		super.Enter()
		show_potential_targets(base_skill, character.GetPosition())
		show_move_area()
		input_service.RefocusCell()
		#focus_cell(input_service.focused_cell)
		pass
	
	func Exit()   -> void:
		super.Exit()
		base_skill.EndFocus()
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.MOVE_ZONE)
		pass
	
	func focus_cell(cell : Vector2i)  -> void:
		if   can_use_skill(base_skill, cell):
			base_skill_context = base_skill.FocusCell(cell)
			cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_SELECTED, base_skill_context.affected_cells)
		
		elif can_move_to_cell(cell):
			if  base_skill != null:
				base_skill.EndFocus()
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
		if can_use_skill(base_skill, cell):
			state_machine_character.Attack(base_skill, cell)
		if can_move_to_cell(cell):
			camera_sm.OnCharacter(character)
			state_machine_character.Move(cell)
		unfocus_cell(cell)
		pass
	
	func drag_request() -> void:
		camera_sm.Manual()
		pass
	
	func Cancel() -> void:
		super.Cancel()
		parent_state.Base()
		camera_sm.OnCharacter(character)
		pass
	pass

class SkillCharacter        extends SkillSelect:
	var skill_character         : WarpedSkillCharacter:
		set(value): return
		get:        return skill
	
	var skill_context_character : SkillContextCharacter:
		set(value): return
		get:        return skill_context
	
	func Enter()  -> void:
		super.Enter()
		#camera_sm.SkillAim(character)
		skill_context = skill.FocusCell(character.move_service.map_position)
		cells_displayer.SetDrawingCells(CellsDrawer.CELL_TYPE.ATTACK_RANGE, skill.GetRangeCells(skill_context))
		pass
	
	func Exit()   -> void:
		super.Exit()
		displayer.ClearTypeCells(CellsDrawer.CELL_TYPE.ATTACK_RANGE)
		pass
	
	func select_cell(cell : Vector2i) -> void:
		if can_use_skill(skill, cell):
			state_machine_character.Attack(skill, cell)
		super.select_cell(cell)
		pass
	pass

class SkillHero             extends SkillSelect:
	func Enter()  -> void:
		super.Enter()
		#camera_sm.AimOnCell()
		pass
	
	func select_cell(cell : Vector2i) -> void:
		if can_use_skill(skill, cell):
			state_machine_hero.SkillActivate(skill, cell)
		super.select_cell(cell)
		pass
	pass
