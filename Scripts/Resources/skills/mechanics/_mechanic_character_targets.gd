@icon("uid://bo0ggeargyh3i")
@abstract
class_name MechanicCharactersTarget
extends    MechanicBaseSkill

func activation(context : SkillContext) -> void:
	for character_cell : Vector2i in context.affected_characters:
		var character : BaseCharacter = context.get_affected_character(character_cell)
		activation_on_character(character, context)
	pass

@abstract
func activation_on_character(character : BaseCharacter, context : SkillContext) -> void
