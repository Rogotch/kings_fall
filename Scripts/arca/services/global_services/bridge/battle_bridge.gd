class_name DataBridgeBattle
extends RefCounted

var turns_sm : SMBattleTurns 
var input_sm : SMBattleInput 
var hero     : BattleControllerHero 

static func get_inject_dependencies() -> Array:
	return [
			SMBattleTurns,
			SMBattleInput,
			BattleControllerHero,
		]

func inject_dependencies(
		_turns_sm       : SMBattleTurns,
		_input_sm       : SMBattleInput,
		hero_controller : BattleControllerHero 
	) -> void:
	if _turns_sm       != null:
		turns_sm = _turns_sm
	if _input_sm       != null:
		input_sm = _input_sm
	if hero_controller != null:
		hero     = hero_controller
	pass
 
func GetCurrentCharacter() -> BaseCharacter:
	var character : BaseCharacter = turns_sm.GetCurrentCharacter()
	if  character == null:
		push_error("Не смогли получить персонажа")
	return character
	pass

func CancelSelectingCharacterSkill(character : BaseCharacter) -> void:
	input_sm.SelectCellSingleBase(character)
	pass

func SelectCharacterSkill(character : BaseCharacter, index : int) -> void:
	input_sm.SelectCellSingleSkill(character, character.skills_manager.skills[index])
	pass

func EndTurn() -> void:
	var character : BaseCharacter = turns_sm.GetCurrentCharacter()
	turns_sm.EndTurn()
	pass
