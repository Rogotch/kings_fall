class_name SkillContext
extends Resource

var move_system         : BattleMoveSystem
var vfx_player          : SkillsVFXPlayer
var timers_provider     : TimersProvider

var owner               : BaseCharacter
var owner_position      : Vector2i

var selected_cell       : Vector2i
var range_cells         : Array[Vector2i]
var potential_targets   : Array[Vector2i]
var focused_cells       : Array[Vector2i]
var affected_cells      : Array[Vector2i]
var affected_characters : Dictionary[Vector2i, BaseCharacter]

static func get_dependencies() -> Array:
	return 	[
				BattleMoveSystem,
				SkillsVFXPlayer,
				TimersProvider,
			]

func _init(
		battle_move_system : BattleMoveSystem,
		skills_vfx_player  : SkillsVFXPlayer,
		t_provider         : TimersProvider,
		) -> void:
	move_system     = battle_move_system
	vfx_player      = skills_vfx_player
	timers_provider = t_provider
	pass

static func get_inject_dependencies() -> Array:
	return []

func inject_dependencies(character : BaseCharacter) -> void:
	owner          = character
	owner_position = character.move_service.map_position
	pass

func FilterAffectedCells(filter_method : Callable) -> void:
	affected_cells = affected_cells.filter(filter_method)
	pass

func SetAffectedCharacters() -> void:
	affected_characters.clear()
	for cell in affected_cells:
		if has_character(cell):
			affected_characters[cell] = get_character(cell)
	pass

func has_character(on_cell : Vector2i) -> bool:
	return !move_system.IsCellFree(on_cell)
	pass

func get_affected_character(on_cell : Vector2i) -> BaseCharacter:
	return affected_characters[on_cell]
	pass

func get_character(on_cell : Vector2i) -> BaseCharacter:
	return move_system.GetCharacterByMap(on_cell)
	pass

func get_cells_distance_to_activation() -> float:
	return owner_position.distance_to(selected_cell)
	pass
