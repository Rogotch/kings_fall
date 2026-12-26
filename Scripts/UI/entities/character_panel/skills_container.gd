class_name SkillsBox
extends MarginContainer

signal skill_input_toggled(toggled : bool, index : int)
signal skill_mouse_entered(index : int)
signal skill_mouse_exited(index : int)

@export var skills_box : HBoxContainer
var skill_buttons      : Array[SkillButtonBattle]
var left               : bool 

func set_left_orientation(flag : bool) -> void:
	left = true
	pass

func SetSkills(skills_manager : SkillsManager) -> void:
	for i in skill_buttons.size():
		var button : SkillButtonBattle = skill_buttons[i]
		var skill_index : int = get_skill_index(i)
		if  skills_manager.skills.size() <= skill_index:
			button.Clear()
			button.Disable(true)
			button.ShowButtonNum(false)
			continue
		var skill : WarpedSkill = skills_manager.skills[skill_index]
		button.ShowButtonNum(true)
		# TODO Забиндить кнопки
		# TODO Показывать актуальную кнопку, если она перебинжена
		# TODO Не показывать у героя, показывать уникальные
		# TODO Не зеркалить кнопки
		button.SetButtonNum(skill_index + 1)
		UpdateButton(skill_index, skill)
	pass

func UpdateButton(index : int, skill : WarpedSkill) -> void:
	var button : SkillButtonBattle = GetButton(index)
	button.SetUpByWarpedSkill(skill)
	pass

func AddSkillButton(skill_button : SkillButtonBattle, index : int) -> SkillButtonBattle:
	#var skill_button : SkillButtonBattle = skill_ui_factory.CreateButton()
	skill_button.skill_input_toggled.connect(select_skill.bind(index))
	skill_button.skill_mouse_entered.connect(focus_skill.bind(index))
	skill_button.skill_mouse_exited.connect(unfocus_skill.bind(index))
	skills_box.add_child(skill_button)
	skill_buttons.append(skill_button)
	skill_button.Clear()
	return skill_button
	pass

func Cancel(exeption : int = -1) -> void:
	for i in skill_buttons.size():
		if i == get_skill_index(exeption):
			continue
		var button : SkillButtonBattle = skill_buttons[i]
		button.Cancel()
	pass

func GetButton(index : int) -> SkillButtonBattle:
	return skill_buttons[index]
	pass
	
func CancelButton(index : int) -> void:
	var button : SkillButtonBattle = GetButton(get_skill_index(index))
	button.Cancel()
	pass

func select_skill(toggled : bool, index : int) -> void:
	skill_input_toggled.emit(toggled, get_skill_index(index))
	pass

func focus_skill(index : int) -> void:
	skill_mouse_entered.emit(get_skill_index(index))
	pass

func unfocus_skill(index : int) -> void:
	skill_mouse_exited.emit(get_skill_index(index))
	pass

func get_skill_index(index : int) -> int:
	return index if left else skill_buttons.size() - 1 - index
	pass 
