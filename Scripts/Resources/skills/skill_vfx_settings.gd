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
@export var playing_target        : PLAYING_TARGETS
@export var delay_to_hit          : float
@export var randomed_delay        : bool
@export var delay_rand_from       : float
@export var delay_rand_to         : float
@export var randomed_speed_scale  : bool
@export var speed_scale_rand_from : float
@export var speed_scale_rand_to   : float

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	pathes.append(vfx_scene)
	return pathes
	pass

func GetRandDelay() -> float:
	return randf_range(delay_rand_from, delay_rand_to)
	pass

func GetRandSpeedScale() -> float:
	return randf_range(speed_scale_rand_from, speed_scale_rand_to)
	pass
