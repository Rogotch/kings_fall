@abstract
class_name StatesBattleCamera
extends RefCounted

var camera_state_machine : SMBattleCamera

var camera         : BattleCamera:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.camera
var move_system    : BattleMoveSystem:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.move_system
var parameters     : BattleSceneParameters:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.parameters
var input_listener : InputListener:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.input_listener
var configs        : RunConfigsBattle:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.configs

func _init(state_machine : SMBattleCamera) -> void:
	camera_state_machine = state_machine
	pass

func Enter():
	connect_action()
	pass

func Exit():
	disconnect_action()
	pass

func StateTick():
	pass

func connect_action() -> void:
	pass

func disconnect_action() -> void:
	pass

class BattleStart extends StatesBattleCamera:
	func _init(state_machine : SMBattleCamera) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		var center : Vector2 = parameters.battle_field_parameters.GetCenterPosition(move_system.GetPositionByMap)
		camera.weight   = configs.camera_lerp_weight_start_battle
		camera.position = center + configs.camera_start_battle_offset
		camera.SetTarget(center)
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

@abstract
class CharacterFocused extends StatesBattleCamera:
	var character : BaseCharacter
	func _init(state_machine : SMBattleCamera, focused_character : BaseCharacter) -> void:
		super._init(state_machine)
		character = focused_character
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class OnCharacter extends CharacterFocused:
	func Enter():
		super.Enter()
		camera.weight = configs.camera_lerp_weight_on_character
		pass
	
	func Exit():
		super.Exit()
		pass
	
	func StateTick():
		camera.target = character.position
		pass
	pass

class Manual extends StatesBattleCamera:
	var action : InputAction.IADrag
	
	func Enter():
		action = input_listener.Drag()
		super.Enter()
		camera.manual = true
		pass
	
	func Exit():
		super.Exit()
		camera.manual = false
		pass
	
	func connect_action() -> void:
		action.relative_drag.connect(relative_drag)
		pass
	
	func disconnect_action() -> void:
		action.relative_drag.disconnect(relative_drag)
		pass
	
	func relative_drag(relative : Vector2) -> void:
		camera.position = camera.position - relative / camera.zoom
		pass
	pass

class AimOnCell extends StatesBattleCamera:
	var action : InputAction.IASelectCell
	func Enter():
		camera.weight = configs.camera_lerp_weight_aim_ability
		if input_listener.current_input is InputAction.IASelectCell:
			action = input_listener.current_input
		else:
			push_error("Wrong action type")
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	
	func connect_action() -> void:
		super.connect_action()
		if  action is not InputAction.IASelectCell:
			return
		action.cell_focused.connect(cell_focused)
		pass
	
	func disconnect_action() -> void:
		super.disconnect_action()
		if  action is not InputAction.IASelectCell:
			return
		action.cell_focused.disconnect(cell_focused)
		pass
	
	func cell_focused(cell : Vector2i) -> void:
		var cell_position : Vector2 = move_system.GetPositionByMap(cell)
		camera.SetTarget(cell_position)
		pass
	pass

class SkillAim  extends AimOnCell:
	var character : BaseCharacter
	func _init(state_machine : SMBattleCamera, focused_character : BaseCharacter) -> void:
		super._init(state_machine)
		character = focused_character
		pass
	
	func cell_focused(cell : Vector2i) -> void:
		var cell_position : Vector2 = move_system.GetPositionByMap(cell)
		var target : Vector2 = (cell_position - character.position) * configs.camera_focus_position + character.position
		camera.SetTarget(target)
		pass
	pass

#class FocusOnDamagedCharacter extends CharacterFocused:
