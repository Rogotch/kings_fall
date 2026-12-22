@abstract
## Только логика поведения интерфейса, логика взаимодействия с другими системами в states_battle_interface
class_name StatesSkillsPanel
extends RefCounted


signal skill_focused(index : int)
signal skill_unfocused(index : int)
signal skill_pressed(press_flag : bool, index : int)

var state_machine : SMSkillsPanel

var panel     : SkillsPanel:
	set(value): return
	get:
		return null if state_machine == null else state_machine.panel

var events    : BattleEvents:
	set(value): return
	get:
		return null if state_machine == null else state_machine.events

var configs   : RunConfigsUI:
	set(value): return
	get:
		return null if state_machine == null else state_machine.ui_configs

var factory_s : FactorySkillUI:
	set(value): return
	get:
		return null if state_machine == null else state_machine.factory_sb

func _init(sm : SMSkillsPanel) -> void:
	state_machine = sm
	pass

func Enter() -> void:
	connect_events()
	connect_panel()
	pass

func Exit() -> void:
	disconnect_events()
	disconnect_panel()
	pass

func connect_events() -> void:
	pass

func disconnect_events() -> void:
	pass

func connect_panel() -> void:
	panel.skill_focus_on.connect(skill_focus_on)
	panel.skill_focus_off.connect(skill_focus_off)
	panel.skill_selected.connect(skill_selected)
	pass

func disconnect_panel() -> void:
	panel.skill_focus_on.disconnect(skill_focus_on)
	panel.skill_focus_off.disconnect(skill_focus_off)
	panel.skill_selected.disconnect(skill_selected)
	pass

func skill_focus_on(index : int) -> void:
	
	pass

func skill_focus_off(index : int) -> void:
	
	pass

func skill_selected(select_flag : bool, index : int) -> void:
	
	pass


@abstract
class SetOwnerData     extends StatesSkillsPanel:
	func _init(
			state_m    : SMSkillsPanel,
		) -> void:
		super._init(state_m)
		pass
	
	func Enter() -> void:
		super.Enter()
		panel.visible = true
		pass
	
	func skill_focus_on(index : int) -> void:
		if !has_skill_by_index(index):
			return
		var skill : WarpedSkill = get_skill_by_index(index)
		pass
	
	func skill_focus_off(index : int) -> void:
		if !has_skill_by_index(index):
			return
		var skill : WarpedSkill = get_skill_by_index(index)
		pass
	
	func skill_selected(select_flag : bool, index : int) -> void:
		panel.skills_container.Cancel(index)
		pass
	
	func cancel() -> void:
		panel.skills_container.Cancel()
		pass
	
	func skill_used_index(index : int) -> void:
		pass
	
	func skill_used(index : int, skill : WarpedSkill) -> void:
		panel.CancelButton(index)
		panel.UpdateButton(index, skill)
		pass
		
	func has_skill_by_index(index : int) -> bool:
		return false
		pass
	
	func get_skill_by_index(index : int) -> WarpedSkill:
		return null
		pass
	
	func connect_events() -> void:
		events.cancel          .connect(cancel)
		pass
	
	func disconnect_events() -> void:
		events.cancel          .disconnect(cancel)
		pass
	
	func set_skills(skills : SkillsManager) -> void:
		panel.skills_container .SetSkills(skills)
		pass
	
	func set_avatar_img(img : Texture2D) -> void:
		pass
	
	func set_avatar_entity(entity_path : String) -> void:
		pass
	pass

@abstract
class SetUpPanel          extends StatesSkillsPanel:
	func Enter() -> void:
		super.Enter()
		set_buttons()
		pass
	
	func set_buttons() -> void:
		for i in configs.battle_skills_buttons_in_panel:
			var button : SkillButtonBattle = get_skill_button()
			panel.skills_container.AddSkillButton(button, i)
		pass
	
	func get_skill_button() -> SkillButtonBattle:
		return factory_s.CreateButton()
		pass
	pass

class SetUpPanelHero      extends SetUpPanel:
	pass

class SetUpPanelCharacter extends SetUpPanel:
	pass

class StateHeroPanel      extends SetOwnerData:
	var hero : BattleControllerHero
	func _init(
			state_m : SMSkillsPanel,
			_hero   : BattleControllerHero,
		) -> void:
		super._init(state_m)
		hero = _hero
		pass
	
	func Enter() -> void:
		super.Enter()
		set_skills(hero.skills_manager)
		if hero.hero_data.hero_avatar.is_empty():
			set_avatar_img(hero.hero_data.avatar_texture)
		else:
			set_avatar_entity(hero.hero_data.hero_avatar)
		pass
	
	func skill_used_index(index : int) -> void:
		var skill : WarpedSkill = hero.skills_manager.skills[index]
		skill_used(index, skill)
		pass
	
	func has_skill_by_index(index : int) -> bool:
		return hero.skills_manager.skills.size() > index
		pass
	
	func get_skill_by_index(index : int) -> WarpedSkill:
		return hero.skills_manager.skills[index]
		pass
	
	func connect_events() -> void:
		super.connect_events()
		events.skill_used_index_hero.connect(skill_used_index)
		pass
	
	func disconnect_events() -> void:
		super.disconnect_events()
		events.skill_used_index_hero.disconnect(skill_used_index)
		pass
	pass

class StateCharacterPanel extends SetOwnerData:
	var character : BaseCharacter
	func _init(
			state_m    : SMSkillsPanel,
			_character : BaseCharacter,
		) -> void:
		super._init(state_m)
		character = _character
		pass
	
	func Enter() -> void:
		super.Enter()
		set_skills(character.skills_manager)
		if character.data.avatar_entity.is_empty():
			set_avatar_img(character.data.avatar_texture)
		else:
			set_avatar_entity(character.data.avatar_entity)
		pass
	
	func skill_used_index(index : int) -> void:
		var skill : WarpedSkill = character.skills_manager.skills[index]
		skill_used(index, skill)
		pass
	
	func has_skill_by_index(index : int) -> bool:
		return character.skills_manager.skills.size() > index
		pass
	
	func get_skill_by_index(index : int) -> WarpedSkill:
		return character.skills_manager.skills[index]
		pass
	
	func connect_events() -> void:
		super.connect_events()
		events.skill_used_index_character.connect(skill_used_index)
		pass
	
	func disconnect_events() -> void:
		super.disconnect_events()
		events.skill_used_index_character.disconnect(skill_used_index)
		pass
	pass

class Hidden              extends StatesSkillsPanel:
	func Enter() -> void:
		super.Enter()
		panel.visible = false
		pass
	pass
