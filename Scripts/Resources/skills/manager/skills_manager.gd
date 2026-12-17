class_name SkillsManager
extends RefCounted

var factory    : FactoryWarpedSkills

var skills     : Array[WarpedSkill]

static func get_dependencies() -> Array:
	return 	[
				FactoryWarpedSkills,
			]

func _init(
		skills_factory : FactoryWarpedSkills
	) -> void:
	factory = skills_factory
	pass

func Cooldown() -> void:
	for skill in skills:
		skill.skill_status.Cooldown()
	pass

func AddSkill(skill : BaseSkill) -> void:
	pass
