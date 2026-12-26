@tool
class_name FieldDrawerSingleGrid
extends FieldDrawerSingle

@export var field_color        : Color = Color.CORNFLOWER_BLUE:
	set = set_field_color
@export var field_width        : float = 1:
	set = set_field_width
@export var field_antialiased  : bool  = false:
	set = set_field_antialiased

var rects : Array[GridRect]

func set_field_color(value : Color) -> void:
	field_color = value
	pass

func set_field_width(value : float) -> void:
	field_width = value
	pass

func set_field_antialiased(value : bool) -> void:
	field_antialiased = value
	pass

func update(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	update_rects(drawer, battlefield_params)
	recalculate_lines()
	pass

func update_rects(
		drawer : MapDisplayer,
		params : BattleFieldParameters,
	) -> void:
	rects.clear()
	for rect in params.field_rects:
		var new_grid_rect : GridRect = GridRect.new(rect, drawer, grid_type)
		rects.append(new_grid_rect)
	pass

func recalculate_lines() -> void:
	for grid_rect in rects:
		grid_rect.recalculate_lines()
	pass

func draw(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	if  grid_type == null:
		return
	for grid_rect in rects:
		grid_rect.draw(
			field_color,
			field_width,
			field_antialiased)
	pass
