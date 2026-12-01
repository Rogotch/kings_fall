@icon("uid://b2q857gtvrjlu")
class_name CharacterData
extends Resource

@export_file_path("*.tscn") var character_scene  : String
@export_file_path("*.tscn") var character_visual : String

@export var max_health     : int
@export var speed          : int
@export var start_position : Vector2i
@export var avatar_texture : Texture2D

@export_file_path("*.tscn")
var avatar_entity : String

@export var base_skill     : BaseSkill
@export var skills         : Array[BaseSkill]

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	#pathes.append(character_scene)
	pathes.append(character_visual)
	if avatar_entity != null:
		pathes.append(avatar_entity)
	pathes.append_array(base_skill.GetLoadingPathes())
	for skill in skills:
		pathes.append_array(skill.GetLoadingPathes())
	return pathes
	pass
