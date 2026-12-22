@abstract
class_name HeroAction
extends RefCounted

var main_state_machine : SMHeroActions

var events             : BattleEvents   : 
	set(value): return
	get       : return main_state_machine.events
var hero               : BattleControllerHero   : 
	set(value): return
	get       : return main_state_machine.hero_controller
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

#class SkillAction extends HeroAction:
#	var skill : WarpedSkillHero
#	func _init(state_machine : SMHeroActions, hero_skill : WarpedSkillHero) -> void:
#		super._init(state_machine)
#		skill = hero_skill
#		pass
#	pass

class SkillActivate extends HeroAction:
	var skill  : WarpedSkillHero
	var target : Vector2i
	func _init(
			state_machine : SMHeroActions, 
			hero_skill    : WarpedSkillHero,
			new_target    : Vector2i,
		) -> void:
		super._init(state_machine)
		skill = hero_skill
		target = new_target
		pass
	
	func Enter():
		super.Enter()
		skill.Activate(target)
		events.skill_used.emit(skill.skill.tag)
		events.skill_used_index_hero.emit(hero.skills_manager.skills.find(skill))
		#visual.SetDirection(move_service.GetDirection(target))
		#visual.SetState(skill.skill.char_animation_key)
		##visual.SetState(BaseCharacterVisual.ANIMATION_STATE.HURT)
		#visual.attack_hitted.connect(attack_hitted)
		pass
	
	func Exit():
		super.Exit()
		skill.EndFocus()
		#visual.attack_hitted.disconnect(attack_hitted)
		pass
	
	#func attack_hitted() -> void:
	#	skill.Activate(target)
	#	events.skill_used.emit(skill.skill.tag)
	#	events.skill_used_index.emit(hero.skills_manager.skills.find(skill))
	#	pass
	
	func anim_ended(state : BaseCharacterVisual.ANIMATION_STATE) -> void:
		main_state_machine.Active()
		pass
	pass
