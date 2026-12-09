class_name BattleCamera
extends Camera2D

var camera_state_machine : SMBattleCamera

static func get_inject_dependencies() -> Array:
	return [
			SMBattleCamera,
		]

func inject_dependencies(
		state_machine : SMBattleCamera,
	) -> void:
	camera_state_machine = state_machine
	camera_state_machine.camera = self
	pass
