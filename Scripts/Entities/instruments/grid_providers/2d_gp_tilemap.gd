class_name GridProviderFromTilemap
extends    GridProvider

@export var tilemap : TileMapLayer

func get_global_position_by_map(map      : Vector2i) -> Vector2:
	return tilemap.to_global(get_local_position_by_map(map))
	pass

func get_map_by_global_position(position : Vector2)  -> Vector2i:
	return get_map_by_local_position(tilemap.to_local(position))
	pass

func get_local_position_by_map (map      : Vector2i) -> Vector2:
	return tilemap.map_to_local(map)
	pass

func get_map_by_local_position (position : Vector2)  -> Vector2i:
	return tilemap.local_to_map(position)
	pass

func get_cell_size() -> Vector2i:
	return tilemap.tile_set.tile_sizes
	pass
