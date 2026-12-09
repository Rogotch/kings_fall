@abstract
class_name StatesBattleCamera
extends RefCounted

var camera_state_machine : SMBattleCamera

var camera  : BattleCamera:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.camera
var configs : RunConfigsBattle:
	set(value): return null
	get:        return null if camera_state_machine == null else camera_state_machine.configs

func _init(state_machine : SMBattleCamera) -> void:
	camera_state_machine = state_machine
	pass

func Enter():
	pass

func Exit():
	pass

func StateTick():
	pass

class BattleStart extends StatesBattleCamera:
	func _init(state_machine : SMBattleCamera) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

@abstract
class CharacterFocused extends StatesBattleCamera:
	var character : BaseCharacter
	func _init(state_machine : SMBattleCamera, focused_character : BaseCharacter) -> void:
		super._init(state_machine)
		character = focused_character
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class OnCharacter extends CharacterFocused:
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	
	func StateTick():
		camera.position = lerp(camera.position, character.position, configs.camera_lerp_weight)
		pass
	pass

class Manual extends StatesBattleCamera:
	func _init(state_machine : SMBattleCamera) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass

class SkillAim extends StatesBattleCamera:
	func _init(state_machine : SMBattleCamera) -> void:
		super._init(state_machine)
		pass
	
	func Enter():
		super.Enter()
		pass
	
	func Exit():
		super.Exit()
		pass
	pass
