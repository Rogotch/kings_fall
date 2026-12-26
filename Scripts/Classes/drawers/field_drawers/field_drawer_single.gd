@abstract
@tool
class_name FieldDrawerSingle
extends Resource

@export var grid_type          : FieldGridType:
	set = set_grid_type

signal parameters_changed

func set_grid_type(value : FieldGridType) -> void:
	grid_type = value
	parameters_changed.emit()
	pass

func update(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	pass

func draw(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	pass
