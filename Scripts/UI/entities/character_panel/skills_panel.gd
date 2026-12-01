@tool
class_name SkillsPanel
extends MarginContainer

@export var avatar           : CharacterAvatar
@export var skills_container : SkillsBox
@export var box              : HBoxContainer
@export var left             : bool = true     : set = set_left_orientation

var bridge          : DataBridgeBattle
var events          : BattleEvents
var ui_configs      : RunConfigsUI

static func get_inject_dependencies() -> Array:
	return [
			DataBridgeBattle,
			BattleEvents,
			RunConfigsUI,
		]

func inject_dependencies(
		s_bridge : DataBridgeBattle,
		b_events : BattleEvents,
		configs  : RunConfigsUI,
	) -> void:
	bridge     = s_bridge
	events     = b_events
	ui_configs = configs
	events.player_turn_started.connect(player_turn_started)
	events.player_turn_ended.connect(player_turn_ended)
	events.skill_used.connect(skill_used)
	events.cancel.connect(cancel)
	pass

func skill_used(skill_tag : String) -> void:
	cancel()
	pass

func cancel() -> void:
	skills_container.Cancel()
	pass

func set_left_orientation(value : bool) -> void:
	left = value
	if  box != null:
		box.alignment = BoxContainer.ALIGNMENT_BEGIN if left else BoxContainer.ALIGNMENT_END
		if avatar != null:
			box.move_child(avatar, 0 if left else 1)
	pass

func player_turn_started() -> void:
	pass

func player_turn_ended() -> void:
	pass

func _ready() -> void:
	if !Engine.is_editor_hint():
		skills_container.set_left_orientation(left)
	pass # Replace with function body.

func _on_skills_container_skill_input_toggled(toggled: bool, index: int) -> void:
	pass # Replace with function body.


func _on_skills_container_skill_mouse_entered(index: int) -> void:
	pass # Replace with function body.


func _on_skills_container_skill_mouse_exited(index: int) -> void:
	pass # Replace with function body.
