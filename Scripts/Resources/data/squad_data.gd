@icon("uid://bksy4h32g6pgj")
class_name SquadData
extends Resource

@export var squad_members : Array[CharacterData]
@export var hero_data     : HeroData

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String] = []
	for member in squad_members:
		pathes.append_array(member.GetLoadingPathes())
	if hero_data != null:
		pathes.append_array(hero_data.GetLoadingPathes())
	return pathes
	pass
