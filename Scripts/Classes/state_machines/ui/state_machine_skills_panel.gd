class_name SMSkillsPanel
extends RefCounted

var current_state : StatesSkillsPanel
var panel         : SkillsPanel

var bridge        : DataBridgeBattle
var events        : BattleEvents
var ui_configs    : RunConfigsUI
var factory_sb    : FactorySkillUI

static func get_dependencies() -> Array:
	return [
			DataBridgeBattle,
			BattleEvents,
			RunConfigsUI,
			FactorySkillUI,
		]

func _init(
		s_bridge : DataBridgeBattle,
		b_events : BattleEvents,
		configs  : RunConfigsUI,
		sb_fact  : FactorySkillUI,
	) -> void:
	bridge     = s_bridge
	events     = b_events
	ui_configs = configs
	factory_sb = sb_fact
	pass

static func get_inject_dependencies() -> Array:
	return [
		]

func inject_dependencies(
		_panel      : SkillsPanel
	) -> void:
	panel = _panel
	pass

func change_panel_state(new_state : StatesSkillsPanel) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass

func SetUpPanelHero() -> void:
	var new_state : StatesSkillsPanel.SetUpPanelHero = StatesSkillsPanel.SetUpPanelHero.new(self)
	change_panel_state(new_state)
	pass

func SetUpPanelCharacter() -> void:
	var new_state : StatesSkillsPanel.SetUpPanelCharacter = StatesSkillsPanel.SetUpPanelCharacter.new(self)
	change_panel_state(new_state)
	pass

func StateHeroPanel(hero : BattleControllerHero) -> void:
	var new_state : StatesSkillsPanel.StateHeroPanel = StatesSkillsPanel.StateHeroPanel.new(self, hero)
	change_panel_state(new_state)
	pass

func StateCharacterPanel(character : BaseCharacter) -> void:
	var new_state : StatesSkillsPanel.StateCharacterPanel = StatesSkillsPanel.StateCharacterPanel.new(self, character)
	change_panel_state(new_state)
	pass

func Hidden() -> void:
	var new_state : StatesSkillsPanel.Hidden = StatesSkillsPanel.Hidden.new(self)
	change_panel_state(new_state)
	pass
