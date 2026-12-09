class_name SMBattleCamera
extends    RefCounted

var current_state : StatesBattleCamera
var camera        : BattleCamera
var configs       : RunConfigsBattle

static func get_dependencies() -> Array:
	return [
			RunConfigsBattle,
		]

func _init(
		battle_configs : RunConfigsBattle,
	) -> void:
	configs = battle_configs
	pass

func change_state(new_state : StatesBattleCamera) -> void:
	if  current_state != null:
		current_state.Exit()
	current_state = new_state
	current_state.Enter()
	pass 

func tick(_delta: float) -> void:
	if  current_state != null:
		current_state.StateTick()
	pass

func BattleStart() -> void:
	var new_state : StatesBattleCamera.BattleStart = StatesBattleCamera.BattleStart.new(self)
	change_state(new_state)
	pass

func OnCharacter(character : BaseCharacter) -> void:
	var new_state : StatesBattleCamera.OnCharacter = StatesBattleCamera.OnCharacter.new(self, character)
	change_state(new_state)
	pass

func Manual() -> void:
	var new_state : StatesBattleCamera.Manual      = StatesBattleCamera.Manual.new(self)
	change_state(new_state)
	pass

func SkillAim() -> void:
	var new_state : StatesBattleCamera.SkillAim    = StatesBattleCamera.SkillAim.new(self)
	change_state(new_state)
	pass
