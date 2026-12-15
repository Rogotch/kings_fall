class_name BattleInterface
extends CanvasLayer

@export var battle_ui_context: ContextBattleUI

var interface_sm : SMBattleInterface

func _ready() -> void:
	interface_sm = battle_ui_context.container.resolve(SMBattleInterface)
	interface_sm.SetUp()
	interface_sm.Hide()
	pass
