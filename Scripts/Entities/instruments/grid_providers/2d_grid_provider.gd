@icon("uid://bpnh320l0oijs")
@abstract
class_name GridProvider
extends Node

@abstract
func get_global_position_by_map(map : Vector2i) -> Vector2
@abstract
func get_map_by_global_position(position : Vector2) -> Vector2i
@abstract
func get_local_position_by_map(map : Vector2i) -> Vector2
@abstract
func get_map_by_local_position(position : Vector2) -> Vector2i
@abstract
func get_cell_size() -> Vector2i
