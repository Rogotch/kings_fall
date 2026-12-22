class_name SMHeroActions
extends RefCounted

var current_state   : HeroAction
var hero_controller : BattleControllerHero
var events          : BattleEvents

static func get_dependencies() -> Array:
	return [
			BattleEvents,
		]

func _init(
		battle_events : BattleEvents,
	) -> void:
	events = battle_events
	pass

static func get_inject_dependencies() -> Array:
	return [
		]

func inject_dependencies(
		hero : BattleControllerHero
	) -> void:
	hero_controller = hero
	pass

func change_state(new_state : HeroAction) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func Inactive() -> void:
	var new_state : HeroAction.Inactive  = HeroAction.Inactive.new(self)
	change_state(new_state)
	pass

func Active() -> void:
	var new_state : HeroAction.Active = HeroAction.Active.new(self)
	change_state(new_state)
	pass

func SkillActivate(skill : WarpedSkillHero, on_cell : Vector2i) -> void:
	var new_state : HeroAction.SkillActivate  = HeroAction.SkillActivate.new(self, skill, on_cell)
	change_state(new_state)
	pass

#func SkillTargeting(skill : WarpedSkillHero) -> void:
#	var new_state : HeroAction.SkillTargeting  = HeroAction.SkillTargeting.new(self, skill)
#	change_state(new_state)
#	pass
