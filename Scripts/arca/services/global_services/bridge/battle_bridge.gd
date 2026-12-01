class_name DataBridgeBattle
extends RefCounted

var turns_sm : SMBattleTurns 
var input_sm : SMBattleInput 

static func get_inject_dependencies() -> Array:
	return [
			SMBattleTurns,
			SMBattleInput,
		]

func inject_dependencies(
		_turns_sm : SMBattleTurns,
		_input_sm : SMBattleInput,
	) -> void:
	if _turns_sm != null:
		turns_sm = _turns_sm
	if _input_sm != null:
		input_sm = _input_sm
	pass
 
func GetCurrentCharacter() -> BaseCharacter:
	var character : BaseCharacter = turns_sm.GetCurrentCharacter()
	if  character == null:
		push_error("Не смогли получить персонажа")
	return character
	pass
 
func HasSkillByIndex(index : int) -> bool:
	var character : BaseCharacter = GetCurrentCharacter()
	return character.skills_manager.skills.size() > index
	pass

func GetSkillByIndex(index : int) -> WarpedSkill:
	var character : BaseCharacter = GetCurrentCharacter()
	return character.skills_manager.skills[index]
	pass

func CancelSelectingSkill() -> void:
	var character : BaseCharacter = GetCurrentCharacter()
	input_sm.SelectCellSingleBase(character)
	pass

func SelectSkill(index : int) -> void:
	var character : BaseCharacter = GetCurrentCharacter()
	input_sm.SelectCellSingleSkill(character, character.skills_manager.skills[index])
	pass
