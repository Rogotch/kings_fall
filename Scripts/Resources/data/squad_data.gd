class_name SquadData
extends Resource

@export var squad_members : Array[CharacterData]

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String] = []
	for member in squad_members:
		pathes.append_array(member.GetLoadingPathes())
	return pathes
	pass
