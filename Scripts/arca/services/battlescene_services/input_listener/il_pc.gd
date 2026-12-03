class_name PCInputListener
extends InputListener

static func get_dependencies() -> Array:
	return 	[
				ScenePathesBattle,
				BattleSceneParameters,
				MapDisplayer,
			]

#func recive_input(event: InputEvent) -> void:
func unhandled_input(event: InputEvent) -> void:
	if !battle_field_parameters.field_has_point(focused_cell):
		return
	if event.is_action("battle_select_cell"):
		select_cell()
	if event.is_action("battle_cancel_action"):
		cancel()
	pass

func get_raw_focused_cell() -> Vector2i:
	return battle_map.local_to_map(battle_map.get_local_mouse_position())
	pass

func physics_tick(delta: float) -> void:
	var  cell : Vector2i = get_raw_focused_cell()
	if   cell != focused_cell && cells_displayer != null:
		focused_cell = cell
		if battle_field_parameters.field_has_point(cell):
			focus_cell(cell)
		else:
			unfocus_cell()
	pass
