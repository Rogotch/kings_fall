class_name SkillContextCharacter
extends SkillContext

var owner               : BaseCharacter
var owner_position      : Vector2i

static func get_dependencies() -> Array:
	return 	[
				BattleMoveSystem,
				SkillsVFXPlayer,
				TimersProvider,
			]

static func get_inject_dependencies() -> Array:
	return []

func inject_dependencies(character : BaseCharacter) -> void:
	owner          = character
	owner_position = character.move_service.map_position
	pass

func get_cells_distance_to_activation() -> float:
	return owner_position.distance_to(selected_cell)
	pass

func create_damage_context() -> DamageContext:
	var new_damage_context : DamageContext = DamageContext.new()
	new_damage_context.source_character    = owner
	return new_damage_context
	pass
