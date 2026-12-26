@abstract
class_name InputAction
extends RefCounted

signal activated
signal performed
signal canceled

var input_listener : InputListener

func _init(listener : InputListener) -> void:
	input_listener = listener
	pass

func Enter() -> void:
	pass

func Exit() -> void:
	pass

func Activate() -> void:
	activated.emit()
	pass

func Perform() -> void:
	performed.emit()
	pass

func Cancel()  -> void:
	FullCancel()
	pass

func FullCancel()  -> void:
	canceled.emit()
	pass

func ReciveRelative(relative : Vector2)  -> void:
	pass

#func ReciveInput(event : InputEvent) -> void:
#	if event.is_action("battle_camera_drag"):
#		action_battle_camera_drag(event)
#	if event.is_action_released("battle_cancel_action"):
#		action_battle_cancel_action()
#	if event.is_action_released("battle_select_cell"):
#		action_battle_select_cell()
#	pass
#
#func action_battle_camera_drag(event : InputEventAction) -> void:
#	if event.is_pressed():
#		input_listener.start_hold()
#	else:
#		input_listener.stop_hold()
#	pass
#
#func action_battle_cancel_action() -> void:
#	Cancel()
#	pass
#
#func action_battle_select_cell() -> void:
#	if !battle_field_parameters.field_has_point(focused_cell):
#		return
#	select_cell()
#	pass


class IAFocusCell  extends  InputAction:
	signal cell_focused  (cell : Vector2i)
	signal cell_unfocused(cell : Vector2i)
	
	var unfocused    : bool
	var focused_cell : Vector2i
	
	func FocusCell(selected_cell : Vector2i) -> void:
		if focused_cell != selected_cell || unfocused:
			cell_unfocused.emit(focused_cell)
		unfocused = false
		focused_cell = selected_cell
		cell_focused.emit(selected_cell)
		pass
	
	func UnfocusCell() -> void:
		unfocused = true
		cell_unfocused.emit(focused_cell)
		pass
	
	func _to_string() -> String:
		return &"IAFocusCell"
		pass
	pass

class IASelectCell extends  IAFocusCell:
	signal cell_selected(cell : Vector2i)
	func Activate() -> void:
		super.Activate()
		cell_selected.emit(focused_cell)
		pass
	
	func _to_string() -> String:
		return &"IASelectCell"
		pass
	pass

class IADrag extends  InputAction:
	signal drag_started
	signal drag_stopped
	signal relative_drag(value : Vector2)
	var draging : bool
	
	func Enter() -> void:
		super.Enter()
		StartDrag()
		pass
	
	func StartDrag() -> void:
		draging = true
		drag_started.emit()
		pass
	
	func StopDrag() -> void:
		draging = false
		drag_stopped.emit()
		pass
	
	func ReciveRelative(relative : Vector2)  -> void:
		if draging:
			relative_drag.emit(relative)
		pass
	
	func Cancel()  -> void:
		pass
	
	func _to_string() -> String:
		return &"IADrag"
		pass
	pass
