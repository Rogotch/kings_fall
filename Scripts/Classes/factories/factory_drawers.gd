class_name FactoryDrawers
extends RefCounted

var container   : ArcaContainer

enum TYPE_DRAWER {NONE, CELLS, FIELD}
enum FIELD_TYPE  {NONE, GRID, CELLS}

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func create_cells_drawer(
		params             : CellsDrawerParameters,
		battlefield_params : BattleFieldParameters
	) -> CellsDrawer:
	var drawer    : CellsDrawer = container.resolve(CellsDrawer) 
	container.inject(drawer, [battlefield_params, params])
	return drawer
	pass

func create_field_drawer(
		params             : DrawerParameters,
		battlefield_params : BattleFieldParameters,
		) -> FieldDrawer:
	var drawer    : FieldDrawer = container.resolve(FieldDrawer)
	container.inject(drawer, [battlefield_params, params])
	return drawer
	pass
