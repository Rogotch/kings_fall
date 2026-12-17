class_name SkillsManagerHero
extends    SkillsManager

static func get_dependencies() -> Array:
	return 	[
				FactoryWarpedSkills,
			]
	pass

func AddSkill(skill : BaseSkill) -> void:
	skills.append(factory.CreateHeroSkill(skill))
	pass
