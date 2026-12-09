@abstract
#class_name MainState
extends RefCounted

var main_state_machine : StateMachine

var param : Param:
	set(value): return null
	get:        return null if main_state_machine == null else main_state_machine.param

func _init(state_machine : StateMachine) -> void:
	main_state_machine = state_machine
	pass

func Enter():
	pass

func Exit():
	pass

class FirstState extends MainState:
	func _init(state_machine : StateMachine) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class SecondState extends MainState:
	func _init(state_machine : StateMachine) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class ThirdState extends MainState:
	func _init(state_machine : StateMachine) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass
