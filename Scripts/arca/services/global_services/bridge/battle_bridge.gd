class_name DataBridgeBattle
extends RefCounted

var turns_sm : SMBattleTurns 
var input_sm : SMBattleInput 
var heroes   : AllHeroesController 

static func get_inject_dependencies() -> Array:
	return [
			SMBattleTurns,
			SMBattleInput,
			AllHeroesController,
		]

func inject_dependencies(
		_turns_sm  : SMBattleTurns,
		_input_sm  : SMBattleInput,
		all_heroes : AllHeroesController,
	) -> void:
	if _turns_sm  != null:
		turns_sm = _turns_sm
	if _input_sm  != null:
		input_sm = _input_sm
	if all_heroes != null:
		heroes   = all_heroes
	pass
 
func GetCurrentCharacter() -> BaseCharacter:
	var character : BaseCharacter = turns_sm.GetCurrentCharacter()
	if  character == null:
		push_error("Не смогли получить персонажа")
	return character
	pass

func CancelSelectingSkill() -> void:
	input_sm.Base()
	pass

func SelectCharacterSkill(character : BaseCharacter, index : int) -> void:
	input_sm.SelectSkillCharacter(character.skills_manager.skills[index])
	pass

func SelectHeroSkill(index : int) -> void:
	var hero : BattleControllerHero = heroes.hero_player
	input_sm.SelectSkillHero(hero.skills_manager.skills[index])
	pass

#func SelectCharacterSkill(character : BaseCharacter, index : int) -> void:
#	input_sm.SelectCellSingleSkill(character, character.skills_manager.skills[index])
#	pass

func EndTurn() -> void:
	var character : BaseCharacter = turns_sm.GetCurrentCharacter()
	turns_sm.EndTurn()
	pass
