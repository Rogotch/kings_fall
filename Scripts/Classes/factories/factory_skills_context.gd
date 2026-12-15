class_name FactorySkillsContext
extends RefCounted

var container : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func CreateContextCharacter(character : BaseCharacter) -> SkillContextCharacter:
	var context : SkillContextCharacter = container.resolve(SkillContextCharacter)
	container.inject(context, [character])
	return context
	pass
	
func CreateContextHero(character : BaseCharacter) -> SkillContextHero:
	var context : SkillContextHero = container.resolve(SkillContextHero)
	return context
	pass
	
