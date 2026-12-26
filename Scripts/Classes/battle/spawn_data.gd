class_name SpawnData
extends Resource

@export var character      : CharacterData
@export var spawn_position : Vector2i

func GetCharacterForSpawn() -> CharacterData:
	return character
	pass

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String] = []
	return character.GetLoadingPathes()
	pass
