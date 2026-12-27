class_name BEC_AllCharacterDied
extends    BattleEndConditions

@export var player : bool
var characters : AllCharactersController

static func get_inject_dependencies() -> Array:
	return [
			AllCharactersController,
		]

func inject_dependencies(
		chars : AllCharactersController,
	) -> void:
	characters = chars
	pass

func Check() -> bool:
	var target_characters : Array[BaseCharacter] =\
		characters.get_characters_player()\
		if player else\
		characters.get_characters_enemy()
	
	var alive_characters  : Array[BaseCharacter] = target_characters.filter(
		func(character : BaseCharacter): return character.IsAlive())
	
	return alive_characters.size() > 0
	pass
