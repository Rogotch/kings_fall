@abstract
class_name HeroAction
extends RefCounted

var main_state_machine : SMHeroActions

#var param : Param:
#	set(value): return null
#	get:        return null if main_state_machine == null else main_state_machine.param

func _init(state_machine : SMHeroActions) -> void:
	main_state_machine = state_machine
	pass

func Enter():
	pass

func Exit():
	pass

class Inactive extends HeroAction:
	func _init(state_machine : SMHeroActions) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class Active extends HeroAction:
	func _init(state_machine : SMHeroActions) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class SkillAction extends HeroAction:
	var skill : WarpedSkillHero
	func _init(state_machine : SMHeroActions, hero_skill : WarpedSkillHero) -> void:
		super._init(state_machine)
		skill = hero_skill
		pass
	pass

class SkillTargeting extends SkillAction:
	func _init(state_machine : SMHeroActions, hero_skill : WarpedSkillHero) -> void:
		super._init(state_machine, skill)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class SkillActivate extends SkillAction:
	func _init(state_machine : SMHeroActions, hero_skill : WarpedSkillHero) -> void:
		super._init(state_machine, skill)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass
