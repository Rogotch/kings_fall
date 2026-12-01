@abstract
class_name BaseSkillMechanic
extends Resource

@export var vfx_settings : SkillVFXPlayerSetting

func Activate(context : SkillContext) -> void:
	if vfx_settings != null:
		context.vfx_player.PlaySkillMechanicsVFX(vfx_settings, context)
	pass

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	if vfx_settings != null:
		pathes.append_array(vfx_settings.GetLoadingPathes())
	return pathes
	pass
