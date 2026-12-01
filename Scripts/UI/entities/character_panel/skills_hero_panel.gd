@tool
class_name BattleHeroPanel
extends SkillsPanel

static func get_inject_dependencies() -> Array:
	return [
			DataBridgeBattle,
			BattleEvents,
			RunConfigsUI,
		]

func player_turn_started() -> void:
	skills_container.visible = true
	pass

func player_turn_ended() -> void:
	skills_container.visible = false
	pass

func _on_skills_container_skill_input_toggled(toggled: bool, index: int) -> void:
	pass # Replace with function body.

func _on_skills_container_skill_mouse_entered(index: int) -> void:
	pass # Replace with function body.

func _on_skills_container_skill_mouse_exited(index: int) -> void:
	pass # Replace with function body.
