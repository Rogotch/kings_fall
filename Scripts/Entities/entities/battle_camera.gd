class_name BattleCamera
extends Camera2D

var camera_state_machine : SMBattleCamera
var configs              : RunConfigsBattle
var target               : Vector2
var manual               : bool = false

static func get_inject_dependencies() -> Array:
	return [
			SMBattleCamera,
			RunConfigsBattle,
		]

func inject_dependencies(
		state_machine : SMBattleCamera,
		battle_configs : RunConfigsBattle,
	) -> void:
	camera_state_machine = state_machine
	configs        = battle_configs
	camera_state_machine.camera = self
	pass

func _physics_process(delta: float) -> void:
	if !manual:
		position = lerp(position, target, configs.camera_lerp_weight)
	pass
