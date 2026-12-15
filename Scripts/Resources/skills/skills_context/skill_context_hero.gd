class_name SkillContextHero
extends SkillContext

static func get_dependencies() -> Array:
	return 	[
				BattleMoveSystem,
				SkillsVFXPlayer,
				TimersProvider,
			]

func create_damage_context() -> DamageContext:
	var new_damage_context : DamageContext = DamageContext.new()
	return new_damage_context
	pass
