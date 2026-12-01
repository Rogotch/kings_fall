@abstract
class_name MechanicBaseSkill
extends Resource

@export var vfx_settings     : SkillVFXPlayerSetting

func activation(context : SkillContext) -> void:
	pass

func Activate(context : SkillContext) -> void:
	if vfx_settings != null:
		play_vfx(context)
		context.timers_provider.GetTimer(vfx_settings.delay_to_hit).timeout.connect(activation.bind(context))
	else:
		activation(context)
	pass

func play_vfx(context : SkillContext) -> void:
	#var random_delay
	#context.timers_provider.GetTimer()
	context.vfx_player.PlaySkillMechanicsVFX(vfx_settings, context)
	pass

func GetLoadingPathes() -> Array[String]:
	var pathes : Array[String]
	if vfx_settings != null:
		pathes.append_array(vfx_settings.GetLoadingPathes())
	return pathes
	pass
