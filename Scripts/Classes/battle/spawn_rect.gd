@tool
class_name SpawnRect
extends Resource

signal parameters_changed

## Только если область специальная для спавна 
@export var tag          : String                      : set = set_tag
## Флаг того, что область специальная (например, для событий или доп спавна в процессе)
@export var special      : bool                        : set = set_special
## Флаг того, что область для спавна игрока, а не врагов
@export var player_spawn : bool                        : set = set_player_spawn
## Область спавна
@export var rect         : Rect2i                      : set = set_rect
## Направление взгляда персонажей в этом спавне
@export var direction    : Vector2i                    : set = set_direction
## Цвет отрисовки в инспекторе
@export var color        : Color    = Color.CRIMSON : set = set_color

func get_center() -> Vector2i:
	return Rect2i(rect).get_center()
	pass

func get_offset() -> Vector2i:
	var offset : Vector2i = -Vector2i(
		1 - rect.size.x % 2,
		1 - rect.size.y % 2,
	)
	return offset
	pass

func set_tag(value : String) -> void:
	tag = value
	parameters_changed.emit()
	pass

func set_special(value : bool) -> void:
	special = value
	parameters_changed.emit()
	pass

func set_player_spawn(value : bool) -> void:
	player_spawn = value
	parameters_changed.emit()
	pass

func set_rect(value : Rect2i) -> void:
	rect = value
	parameters_changed.emit()
	pass

func set_direction(value : Vector2i) -> void:
	direction = value
	parameters_changed.emit()
	pass

func set_color(value : Color) -> void:
	color = value
	parameters_changed.emit()
	pass

func GetAllCells() -> Array[Vector2i]:
	var cells : Array[Vector2i]
	for     x in rect.size.x:
		for y in rect.size.y:
			var cell : Vector2i = Vector2i(x, y) + rect.position
			cells.append(cell)
	return cells
	pass
