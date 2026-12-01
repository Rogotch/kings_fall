class_name SkillVFXPlayerSetting
extends Resource

enum PLAYING_TARGETS {
		ON_SELECTED_CELL, 
		ON_EACH_FOCUSED_CELL,
		ON_EACH_AFFECTED_CELL,
		ON_EACH_AFFECTED_CHARACTER,
		ON_OWNER_CHARACTER,
	}

@export_file("*.tscn")
var vfx_scene : String
@export var playing_target : PLAYING_TARGETS
@export var randomed       : bool
@export var randomed_delay : float

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	pathes.append(vfx_scene)
	return pathes
	pass
