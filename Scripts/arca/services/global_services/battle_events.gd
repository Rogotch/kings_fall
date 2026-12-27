class_name BattleEvents
extends    RefCounted

signal battle_started
signal battle_winned
signal battle_losed
signal player_turn_started
signal player_turn_ended
signal character_turn(character : BaseCharacter)
signal round_changed(number : int)
signal skill_focused(index  : int)
signal skill_toggled(index  : int, toggled_on : bool)
signal skill_used(skill_tag  : String)
signal skill_used_index_hero(index : int)
signal skill_used_index_character(index : int)
signal skill_used_base
signal cancel
