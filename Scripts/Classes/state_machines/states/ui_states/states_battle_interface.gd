@abstract
## Логика, как интерфейс взаимодействует 
class_name StatesBattleInterface
extends RefCounted

var interface_sm     : SMBattleInterface

var rounds_num_label : BattleRoundLabel :
	set(value): return
	get:        return interface_sm.scene_pathes.round_labels

var panel_hero     : SkillsPanel :
	set(value): return
	get:        return interface_sm.scene_pathes.panel_hero

var panel_character  : SkillsPanel :
	set(value): return
	get:        return interface_sm.scene_pathes.panel_character

var end_turn_button  : Button :
	set(value): return
	get:        return interface_sm.scene_pathes.end_turn_button

var bridge           : DataBridgeBattle :
	set(value): return
	get:        return interface_sm.bridge
	
var events           : BattleEvents :
	set(value): return
	get:        return interface_sm.events
	
var heroes           : AllHeroesController :
	set(value): return
	get:        return interface_sm.bridge.heroes

func _init(
		_interface_sm : SMBattleInterface,
	) -> void:
	interface_sm    = _interface_sm
	pass

func Enter() -> void:
	pass

func Exit() -> void:
	pass

class CharacterTurn extends StatesBattleInterface:
	var character : BaseCharacter
	func _init(
			_interface_sm       : SMBattleInterface,
			selectred_character : BaseCharacter,
		) -> void:
		super._init(_interface_sm)
		character = selectred_character
		pass
	
	func Enter() -> void:
		super.Enter()
		connect_panel_character()
		connect_panel_hero()
		connect_events()
		pass
	
	func Exit() -> void:
		super.Exit()
		disconnect_panel_character()
		disconnect_panel_hero()
		disconnect_events()
		pass
	
	func connect_events() -> void:
		events.cancel.connect(cancel)
		pass
	
	func disconnect_events() -> void:
		events.cancel.disconnect(cancel)
		pass
	
	func connect_panel_character() -> void:
		pass
	func disconnect_panel_character() -> void:
		pass
	
	func connect_panel_hero() -> void:
		pass
	func disconnect_panel_hero() -> void:
		pass
	
	func cancel() -> void:
		pass
	
	func character_skill_selected(toggle_on : bool, index : int) -> void:
		pass
	func character_skill_focused(index : int) -> void:
		pass
	func character_skill_unfocused(index : int) -> void:
		pass
	
	func hero_skill_selected(toggle_on : bool, index : int) -> void:
		pass
	func hero_skill_focused(index : int) -> void:
		pass
	func hero_skill_unfocused(index : int) -> void:
		pass
	pass

class SetUp      extends StatesBattleInterface:
	func Enter() -> void:
		super.Enter()
		panel_hero.state_machine.SetUpPanelHero()
		panel_character.state_machine.SetUpPanelCharacter()
		pass
	pass

class Hidden      extends StatesBattleInterface:
	func Enter() -> void:
		super.Enter()
		panel_hero.state_machine.Hidden()
		panel_character.state_machine.Hidden()
		end_turn_button.visible = false
		pass
	pass

class NewRound   extends StatesBattleInterface:
	var round_number : int
	func _init(
			_interface_sm       : SMBattleInterface,
			num : int,
		) -> void:
		super._init(_interface_sm)
		round_number = num
		pass
	
	func Enter() -> void:
		super.Enter()
		rounds_num_label.RunChangeRound(round_number)
		pass
	pass

class PlayerTurn extends CharacterTurn:
	func Enter() -> void:
		super.Enter()
		if heroes.hero_player != null:
			panel_hero.state_machine.StateHeroPanel(heroes.hero_player)
		panel_character.state_machine.StateCharacterPanel(character)
		end_turn_button.visible = true
		pass
		
	func connect_panel_character() -> void:
		panel_character.skill_selected.connect(skill_selected_character)
		events.skill_used_index_character.connect(skill_used_index)
		pass
	func disconnect_panel_character() -> void:
		panel_character.skill_selected.disconnect(skill_selected_character)
		events.skill_used_index_character.disconnect(skill_used_index)
		pass
	
	func skill_used_index(index : int) -> void:
		#var skill : WarpedSkill = character.skills_manager.skills[index]
		bridge.CancelSelectingSkill()
		pass
	
	func connect_panel_hero() -> void:
		panel_hero.skill_selected.connect(skill_selected_hero)
		events.skill_used_index_hero.connect(skill_used_index)
		pass
	func disconnect_panel_hero() -> void:
		panel_hero.skill_selected.disconnect(skill_selected_hero)
		events.skill_used_index_hero.disconnect(skill_used_index)
		pass
	
	func skill_selected_character(select_flag : bool, index : int) -> void:
		if select_flag:
			bridge.SelectCharacterSkill(character, index)
		else:
			bridge.CancelSelectingSkill()
		pass
	
	func skill_selected_hero(select_flag : bool, index : int) -> void:
		if select_flag:
			bridge.SelectHeroSkill(index)
		else:
			bridge.CancelSelectingSkill()
		pass
	
	func cancel() -> void:
		super.cancel()
		bridge.CancelSelectingSkill()
		pass
	pass

#class EnemyTurn extends CharacterTurn:
#	func Enter() -> void:
#		super.Enter()
#		interface_sm.Hide()
#		pass
#	pass

#class Hidden extends StatesBattleInterface:
	#pass
