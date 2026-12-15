class_name BattleCamera
extends Camera2D

var camera_state_machine : SMBattleCamera
var configs              : RunConfigsBattle
var target               : Vector2
var manual               : bool = false
var weight               : float
var start_position       : Vector2
var current_curve        : Curve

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
		#var distance : Vector2 = target - start_position
		var lerped_value : Vector2 = position.lerp(target, weight)
		position = lerped_value
		#position = Vector2(
		#	ease(lerped_value.x, current_curve.sample(lerped_value.x / distance.x)),
		#	ease(lerped_value.y, current_curve.sample(lerped_value.y / distance.y)),
		#)
		#position = lerp(position, target, weight)
	pass

func SetTarget(new_target : Vector2) -> void:
	start_position = position
	target = new_target
	pass
