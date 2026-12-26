@tool
class_name FieldDrawerSingleCells
extends FieldDrawerSingle

@export var cells_parameters : CellDrawerSingle
#@export var cells_parameters : CellDrawerSingle      : set = set_cells_parameters

func draw(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	#if !draw_flag || parameters == null || battlefield_parameters == null:
	#	return
	draw_cells(drawer, battlefield_params)
	pass

func draw_cells(
		drawer             : MapDisplayer,
		battlefield_params : BattleFieldParameters,
	) -> void:
	if drawer == null || cells_parameters == null: return
	cells_parameters.draw_cells_arr(drawer, CellsDrawer.CELL_TYPE.NONE, battlefield_params.GetAllCells())
	pass
