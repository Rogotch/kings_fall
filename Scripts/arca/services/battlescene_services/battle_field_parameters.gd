@tool
class_name BattleFieldParameters
extends Resource

signal parameters_changed

enum CENTER_POINT_TYPE {CELL, TRANSFORM_POSITION}

@export var field_rects        : Array[Rect2i]                  : set = set_field_rects 
@export_group("Custom center point", "custom_center_point_")
@export var custom_center_point_type     : CENTER_POINT_TYPE
@export var custom_center_point_cell     : Vector2i
@export var custom_center_point_position : Vector2

@export var spawn_rects        : Array[SpawnRect]               : set = set_spawn_rects
@export var draw_order         : Array[CellsDrawer.CELL_TYPE] 

func GetEnemySpawnRects() ->  Array[SpawnRect]:
	return GetCommonSpawnRects(false)
	pass

func GetPlayerSpawnRects() ->  Array[SpawnRect]:
	return GetCommonSpawnRects(true)
	pass

func GetCommonSpawnRects(is_player : bool) ->  Array[SpawnRect]:
	return spawn_rects.filter(func(rect : SpawnRect): return rect.player_spawn == is_player && !rect.special)
	pass

func field_has_point(point : Vector2i) -> bool:
	var contain_rect : Array[Rect2i] = field_rects.filter\
		(
			func(rect : Rect2i):
				return rect.has_point(point)\
		)
	return contain_rect.size() > 0
	pass

func GetCenterPosition(get_position_from_map_callable : Callable) -> Vector2:
	match custom_center_point_type:
		CENTER_POINT_TYPE.CELL:
			return get_position_from_map_callable.call(custom_center_point_cell)
		CENTER_POINT_TYPE.TRANSFORM_POSITION:
			return custom_center_point_position
	return Vector2.ZERO
	pass

func GetCenterPoint() -> Vector2i:
	return Rect2(GetFullRect()).get_center()
	pass

func GetCenterRectPoint() -> Vector2i:
	return GetFullRect().get_center()
	pass

func GetFullRect() -> Rect2i:
	var min_position : Vector2i = field_rects[0].position
	var max_position : Vector2i = field_rects[0].end
	for rect in field_rects:
		print(rect.position, rect.end)
		if rect.position.x < min_position.x:
			min_position.x = rect.position.x
		if rect.position.y < min_position.y:
			min_position.y = rect.position.y
		if  max_position.x < rect.end.x:
			max_position.x = rect.end.x
		if  max_position.y < rect.end.y:
			max_position.y = rect.end.y
	return Rect2i(min_position, max_position - min_position)
	pass

func set_spawn_rects(rects : Array[SpawnRect]) -> void:
	var added_rects   : Array[SpawnRect] = rects.\
		filter(func(rect : SpawnRect): return !spawn_rects.has(rect) && rect != null)
	var removed_rects : Array[SpawnRect] = spawn_rects.\
		filter(func(rect : SpawnRect): return !rects      .has(rect) && rect != null)
	
	
	spawn_rects = rects
	for rect in added_rects:
		rect.parameters_changed.connect(parameters_changed.emit)
		pass
	
	for rect in removed_rects:
		rect.parameters_changed.disconnect(parameters_changed.emit)
		pass
	parameters_changed.emit()
	pass

func set_field_rects(rects : Array[Rect2i]) -> void:
	field_rects = rects
	parameters_changed.emit()
	pass

func GetAllCells() -> Array[Vector2i]:
	var cells : Array[Vector2i]
	for rect in field_rects:
		cells.append_array(get_rect_cells(rect))
	return cells
	pass

func get_rect_cells(rect : Rect2i) -> Array[Vector2i]:
	var cells : Array[Vector2i]
	for     x in rect.size.x:
		for y in rect.size.y:
			var position : Vector2i = Vector2i(x, y) + rect.position
			cells.append(position)
	return cells
	pass
