@icon("uid://dip1kfrrrvl0l")
@tool
extends Node
class_name BattleSceneParameters

@export var battle_field_parameters : BattleFieldParameters : set = set_battle_field_parameters
@export var field_drawer_parameters : FieldDrawerParameters : set = set_field_parameters
@export var cells_drawer_parameters : CellsDrawerParameters : set = set_cells_parameters

@export var grid_displayer   : MapDisplayer

func _ready() -> void:
	if Engine.is_editor_hint() && grid_displayer != null:
		set_field_parameters(field_drawer_parameters)
		set_cells_parameters(cells_drawer_parameters)
		set_battle_field_parameters(battle_field_parameters)
		grid_displayer.tool_set_up()
	update_parameters()
	pass

func set_battle_field_parameters(params : BattleFieldParameters) -> void:
	if (params == null || params != battle_field_parameters) && battle_field_parameters != null:
		battle_field_parameters.parameters_changed.disconnect(update_parameters)
	if params != null && params != battle_field_parameters:
		params.parameters_changed.connect(update_parameters)
	battle_field_parameters = params
	if  grid_displayer != null:
		grid_displayer.battlefield_parameters = battle_field_parameters
	update_parameters()
	pass

func set_field_parameters(params : FieldDrawerParameters) -> void:
	field_drawer_parameters = params
	if  grid_displayer != null:
		grid_displayer.field_parameters = field_drawer_parameters
	update_parameters()
	pass

func set_cells_parameters(params : CellsDrawerParameters) -> void:
	cells_drawer_parameters = params
	if  grid_displayer != null:
		grid_displayer.cells_parameters = cells_drawer_parameters
	if cells_drawer_parameters != null && !cells_drawer_parameters.parameters_changed.is_connected(update_parameters):
		cells_drawer_parameters.parameters_changed.connect(update_parameters)
	update_parameters()
	pass

func update_parameters() -> void:
	if grid_displayer != null:
		grid_displayer.update_parameters()
	pass
