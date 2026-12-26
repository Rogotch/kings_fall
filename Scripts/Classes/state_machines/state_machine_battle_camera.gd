class_name SMBattleCamera
extends    RefCounted

var current_state  : StatesBattleCamera
var camera         : BattleCamera
var move_system    : BattleMoveSystem
var parameters     : BattleSceneParameters
var input_listener : InputListener
var configs        : RunConfigsBattle

static func get_dependencies() -> Array:
	return [
			BattleMoveSystem,
			BattleSceneParameters,
			InputListener,
			RunConfigsBattle,
		]

func _init(
		m_system       : BattleMoveSystem,
		params         : BattleSceneParameters,
		_input         : InputListener,
		battle_configs : RunConfigsBattle,
	) -> void:
	move_system    = m_system
	parameters     = params
	input_listener = _input
	configs        = battle_configs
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

func AimOnCell() -> void:
	var new_state : StatesBattleCamera.AimOnCell   = StatesBattleCamera.AimOnCell.new(self)
	change_state(new_state)
	pass

func SkillAim(from_character : BaseCharacter) -> void:
	var new_state : StatesBattleCamera.SkillAim    = StatesBattleCamera.SkillAim.new(self, from_character)
	change_state(new_state)
	pass
