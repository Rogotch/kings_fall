class_name PCInputListener
extends InputListener

static func get_dependencies() -> Array:
	return 	[
				RunConfigsBattle,
				ScenePathesBattle,
				BattleSceneParameters,
				MapDisplayer,
			]

#func recive_input(event: InputEvent) -> void:
func unhandled_input(event: InputEvent) -> void:
	if current_input == null:
		return
	if event is InputEventMouseMotion:
		current_input.ReciveRelative(event.relative)
		if  hold_checker.active:
			drag_add_relative(event.relative)
	if event.is_action_released("battle_cancel_action"):
			cancel()
	if event.is_action("battle_camera_drag"):
		if event.is_pressed():
			start_hold()
		else:
			stop_hold()
	if event.is_action_released("battle_select_cell"):
		if !battle_field_parameters.field_has_point(focused_cell):
			return
		select_cell()
	pass

func get_raw_focused_cell() -> Vector2i:
	return battle_map.local_to_map(battle_map.get_local_mouse_position())
	pass

func is_can_refocus_cell() -> bool:
	return battle_field_parameters.field_has_point(focused_cell)
	pass

func physics_tick(delta: float) -> void:
	super.physics_tick(delta)
	var  cell : Vector2i = get_raw_focused_cell()
	if   cell != focused_cell && cells_displayer != null:
		focused_cell = cell
		if battle_field_parameters.field_has_point(cell):
			focus_cell(cell)
		else:
			unfocus_cell()
	pass
