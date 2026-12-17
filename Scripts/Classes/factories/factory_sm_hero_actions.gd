class_name FactorySMHeroActions
extends RefCounted

var container   : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func Create(hero_controller : BattleControllerHero) -> SMHeroActions:
	var state_machine : SMHeroActions = container.resolve(SMHeroActions)
	container.inject(state_machine, [hero_controller])
	return state_machine
	pass
