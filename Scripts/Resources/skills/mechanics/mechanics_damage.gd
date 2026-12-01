@icon("uid://cm0ltaqrvkia3")
class_name MechanicDamage
extends    MechanicCharactersTarget

@export var damage : int

func activation_on_character(character : BaseCharacter, context : SkillContext) -> void:
	var damage_context : DamageContext = create_damage_context(context)
	character.controller.state_machine.Hurt(damage_context)
	pass

func create_damage_context(context : SkillContext) -> DamageContext:
	var new_damage_context : DamageContext = DamageContext.new()
	new_damage_context.value               = damage
	new_damage_context.source_character    = context.owner
	return new_damage_context
	pass
