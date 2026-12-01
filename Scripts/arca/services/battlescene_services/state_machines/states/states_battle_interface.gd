@abstract
class_name StatesBattleInterface
extends RefCounted

var interface_sm    : SMBattleInterface

var player_panel    : BattleCharacterPanel :
	set(value):
		return
	get:
		return interface_sm.scene_pathes.player_panel

var character_panel : BattleCharacterPanel :
	set(value):
		return
	get:
		return interface_sm.scene_pathes.character_panel

func _init(
		_interface_sm : SMBattleInterface,
	) -> void:
	interface_sm    = _interface_sm
	pass

func Enter() -> void:
	pass

func Exit() -> void:
	pass

class Hidden      extends StatesBattleInterface:
	func Enter() -> void:
		player_panel.visible = false
		character_panel.visible = false
		pass
	pass

class PlayerState extends StatesBattleInterface:
	func Enter() -> void:
		player_panel.visible = false
		character_panel.visible = false
		pass
	pass

class Canceled    extends StatesBattleInterface:
	func Enter() -> void:
		player_panel.Cancel()
		character_panel.Cancel()
		interface_sm.PlayerTurn()
		pass
	pass


#class Hidden extends StatesBattleInterface:
	#pass
