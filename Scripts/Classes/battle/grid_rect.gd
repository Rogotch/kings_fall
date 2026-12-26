@tool
class_name GridRect
extends RefCounted

var rect                : Rect2i
var cell_position_lamda : Callable 

var   vertical_points   : Array
var horizontal_points   : Array
var drawer              : MapDisplayer
var grid_type           : FieldGridType

func _init(
		grid_rect : Rect2i,
		_drawer   : MapDisplayer,
		type      : FieldGridType,
	) -> void:
	rect                = grid_rect
	cell_position_lamda = _drawer.GetCellPosition
	drawer              = _drawer
	grid_type           = type
	pass

func recalculate_lines() -> void:
	if grid_type == null || drawer == null:
		push_error("Нет возможности пересчитать точки линии")
	var cell_size : Vector2i = drawer.GetCellSize()
	var get_line_points_callable : Callable = grid_type.get_line_points.bind(cell_size)
	calculate_lines(get_line_points_callable, vertical_points, true)
	calculate_lines(get_line_points_callable, horizontal_points, false)
	pass

func draw(
		area_color       : Color,
		area_width       : float,
		area_antialiased : bool,
	) -> void:
	if vertical_points.size() == 0:
		return
	draw_lines(
		vertical_points,
		area_color,
		area_width,
		area_antialiased)
	draw_lines(
		horizontal_points,
		area_color,
		area_width,
		area_antialiased)
	draw_border(
		area_color,
		area_width,
		area_antialiased)
	pass

func calculate_lines(get_line_points_callable : Callable, points_arr : Array, vertical : bool) -> void:
	points_arr.clear()
	var main_axis_vector        : Vector2i = Vector2i.RIGHT if vertical else Vector2i.DOWN
	var secondary_axis_vector   : Vector2i = Vector2i.ONE - main_axis_vector
	var size                    : int = int((rect.size * main_axis_vector).length() + 1)
	for i in size:
		var start_cell_position : Vector2  = cell_position_lamda.call(
			i * main_axis_vector
			+ rect.position)
		var end_cell_position   : Vector2  = cell_position_lamda.call(
			rect.size * secondary_axis_vector
			+ i * main_axis_vector
			+ rect.position)
		points_arr.append(get_line_points_callable.call(start_cell_position, end_cell_position))
	pass

func draw_lines(
		points_arr       : Array,
		area_color       : Color,
		area_width       : float,
		area_antialiased : bool,
	) -> void:
	for points : Array[Vector2] in points_arr:
		drawer.draw_line(
			points[0],
			points[1],
			area_color,
			area_width,
			area_antialiased,
			)
	pass

func draw_border(
		area_color       : Color,
		area_width       : float,
		area_antialiased : bool,
	) -> void:
	var border_points : PackedVector2Array = [
		vertical_points[0][0],
		vertical_points[0][1],
		vertical_points[-1][1], 
		vertical_points[-1][0], 
		vertical_points[0][0]]
	drawer.draw_polyline(
		border_points,
		area_color,
		area_width,
		area_antialiased,
		)
	pass
pass

func draw_full_zone(
		area_color       : Color,
	) -> void:
	var border_points : PackedVector2Array = [
		vertical_points[0][0],
		vertical_points[0][1],
		vertical_points[-1][1], 
		vertical_points[-1][0], 
		vertical_points[0][0]]
	
	drawer.draw_colored_polygon(
		border_points,
		area_color,
		)
	pass
pass
