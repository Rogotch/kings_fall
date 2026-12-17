class_name FactoryWarpedSkills
extends RefCounted

var container : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func CreateCharacterSkill(original_skill : BaseSkill, character : BaseCharacter) -> WarpedSkillCharacter:
	var skill : WarpedSkillCharacter = container.resolve(WarpedSkillCharacter)
	container.inject(skill, [original_skill, character])
	return skill
	pass

func CreateHeroSkill(original_skill : BaseSkill) -> WarpedSkillHero:
	var skill : WarpedSkillHero = container.resolve(WarpedSkillHero)
	container.inject(skill, [original_skill])
	return skill
	pass
	
