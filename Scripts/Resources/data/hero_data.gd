@icon("uid://duwh164x83a1l")
class_name HeroData
extends Resource

@export_file_path("*.tscn") var hero_visual : String
@export_file_path("*.tscn") var hero_avatar : String

@export var avatar_texture : Texture2D
@export var skills         : Array[BaseSkill]

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	#pathes.append(character_scene)
	if !hero_avatar.is_empty():
		pathes.append(hero_avatar)
	if !hero_visual.is_empty():
		pathes.append(hero_visual)
	for skill in skills:
		pathes.append_array(skill.GetLoadingPathes())
	return pathes
	pass
