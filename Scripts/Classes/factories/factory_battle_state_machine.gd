class_name FactorySMBattleTurns
extends RefCounted

var container   : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func Create(character : BaseCharacter) -> SMCharacter:
	var new_state_machine : SMCharacter = container.resolve(SMCharacter)
	container.inject(new_state_machine, [character])
	return new_state_machine
	pass
	
