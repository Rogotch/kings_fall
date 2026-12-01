#class_name SMBattleTurns
extends RefCounted

var current_state : StatesClass

static func get_dependencies() -> Array:
	return [
		]

func _init(
	) -> void:
	pass

func change_state(new_state : StatesClass) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func FirstState() -> void:
	var new_state : StatesClass.FirstState  = StatesClass.FirstState.new(self)
	change_state(new_state)
	pass

func SecondState() -> void:
	var new_state : StatesClass.SecondState = StatesClass.SecondState.new(self)
	change_state(new_state)
	pass

func ThirdState() -> void:
	var new_state : StatesClass.ThirdState  = StatesClass.ThirdState.new(self)
	change_state(new_state)
	pass
