@tool
class_name SkillsPanel
extends MarginContainer

signal skill_selected(press_flag : bool, index : int)
signal skill_focus_on (index : int)
signal skill_focus_off(index : int)

@export var avatar           : CharacterAvatar
@export var skills_container : SkillsBox
@export var box              : HBoxContainer
@export var left             : bool = true     : set = set_left_orientation

var state_machine : SMSkillsPanel

static func get_inject_dependencies() -> Array:
	return [
			FactorySMSkillsPanel,
		]

func inject_dependencies(
		factory : FactorySMSkillsPanel,
	) -> void:
	state_machine = factory.Create(self)
	pass

func set_left_orientation(value : bool) -> void:
	left = value
	if  box != null:
		box.alignment = BoxContainer.ALIGNMENT_BEGIN if left else BoxContainer.ALIGNMENT_END
		if avatar != null:
			box.move_child(avatar, 0 if left else 1)
	pass

func _ready() -> void:
	if !Engine.is_editor_hint():
		skills_container.set_left_orientation(left)
	pass # Replace with function body.

func SetSkills(skills_manager : SkillsManager) -> void:
	skills_container.SetSkills(skills_manager)
	pass

func AddSkillButton(skill_button : SkillButtonBattle, index : int) -> SkillButtonBattle:
	return skills_container.AddSkillButton(skill_button, index)
	pass

func UpdateButton(index : int, skill : WarpedSkill) -> void:
	skills_container.UpdateButton(index, skill)
	pass

func CancelButton(index : int) -> void:
	skills_container.CancelButton(index)
	pass

func _on_skills_container_skill_input_toggled(toggled: bool, index: int) -> void:
	skill_selected.emit(toggled, index)
	pass # Replace with function body.

func _on_skills_container_skill_mouse_entered(index: int) -> void:
	skill_focus_on.emit(index)
	pass # Replace with function body.

func _on_skills_container_skill_mouse_exited(index: int) -> void:
	skill_focus_off.emit(index)
	pass # Replace with function body.
