class_name FactorySMSkillsPanel
extends RefCounted

var container   : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func Create(panel : SkillsPanel) -> SMSkillsPanel:
	var state_machine : SMSkillsPanel = container.resolve(SMSkillsPanel)
	container.inject(state_machine, [panel])
	return state_machine
	pass
