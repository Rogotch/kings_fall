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
	var alive_characters : Array[BaseCharacter] =\
		characters.GetAliveCharactersPlayer()\
		if player else\
		characters.GetAliveCharactersEnemy()
	
	return alive_characters.size() == 0
	pass
