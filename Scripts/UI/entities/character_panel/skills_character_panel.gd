@tool
class_name BattleCharacterPanel
extends SkillsPanel

static func get_inject_dependencies() -> Array:
	return [
			DataBridgeBattle,
			BattleEvents,
			RunConfigsUI,
		]

func player_turn_started() -> void:
	#skills_container.visible = true
	#var character : BaseCharacter = bridge.GetCurrentCharacter()
	#avatar.SetAvatar(character.data.avatar_texture)
	#skills_container.set_skills(character.skills_manager)
	pass

func player_turn_ended() -> void:
	skills_container.visible = false
	pass

func _on_skills_container_skill_input_toggled(toggled: bool, index: int) -> void:
	#if !bridge.HasSkillByIndex(index):
		#return
		#
	pass # Replace with function body.
