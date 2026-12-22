class_name BattleControllerHero
extends    RefCounted

var skills_manager : SkillsManager
var state_machine  : SMHeroActions
var hero_data      : HeroData

static func get_dependencies() -> Array:
	return 	[
				FactorySkillsManagers,
				FactorySMHeroActions,
			]

func _init(
		factory_skills_mangers             : FactorySkillsManagers,
		factory_state_machine_hero_actions : FactorySMHeroActions,
	) -> void:
	skills_manager = factory_skills_mangers.CreateForHero()
	state_machine  = factory_state_machine_hero_actions.Create(self)
	pass 

static func get_inject_dependencies() -> Array:
	return [
		]

func inject_dependencies(
		data : HeroData,
	) -> void:
	hero_data = data
	init_data()
	pass

func init_data() -> void:
	for skill in hero_data.skills:
		skills_manager.AddSkill(skill)
	pass
