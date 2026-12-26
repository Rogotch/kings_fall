class_name CellsDrawer
extends Drawer

## Тип клетки
enum CELL_TYPE {
		## Никакой
		NONE,
		## Клетка цели движения
		MOVE,
		## Зона доступного движения
		MOVE_ZONE,
		## Зона фокуса атаки
		ATTACK_FOCUS,
		## Вся доступная зона для атаки
		ATTACK_RANGE,
		## Потенциальные клетки для атаки
		ATTACK_POTENTIAL,
		## Выбранные клетки для атаки
		ATTACK_SELECTED,
		## Клетка активного персонажа
		CHARACTER_SELECTION,
	}

var battlefield_parameters : BattleFieldParameters

var cells_drawer_parameters : CellsDrawerParameters :
	get:
		return parameters as CellsDrawerParameters
	set(value):
		return

var drawing_cells     : Dictionary[CELL_TYPE, Array]

static func get_inject_dependencies() -> Array:
	return 	[
				ScenePathesBattle,
				MapDisplayer,
			]

func inject_dependencies(
		pathes_node        : ScenePathesBattle,
		displayer          : MapDisplayer,
		battlefield_params : BattleFieldParameters,
		params             : CellsDrawerParameters,
		) -> void:
	set_up(pathes_node.main_map, displayer, battlefield_params, params)
	pass

func set_up(
		_layer             : TileMapLayer, 
		_drawer            : Node2D, 
		battlefield_params : BattleFieldParameters,
		params             : CellsDrawerParameters, 
	) -> void:
	battlefield_parameters = battlefield_params
	parameters             = params
	layer                  = _layer
	drawer                 = _drawer
	update_parameters()
	pass

func update_parameters() -> void:
	super.update_parameters()
	pass

func SetDrawingCells(type : CELL_TYPE, cells : Array[Vector2i]) -> void:
	drawing_cells[type] = cells
	pass

func ClearDrawingCells() -> void:
	drawing_cells.clear()
	pass

func ClearDrawingCellsByType(type : CELL_TYPE) -> void:
	drawing_cells.erase(type)
	pass

func draw() -> void:
	if battlefield_parameters == null:
		return
	for type in battlefield_parameters.draw_order:
		if !drawing_cells.has(type):
			continue
		draw_cells_arr(drawing_cells[type], type)
	pass

func draw_cells_arr(cells : Array[Vector2i], type : CELL_TYPE = CELL_TYPE.NONE) -> void:
	if !draw_flag || cells_drawer_parameters == null || cells_drawer_parameters.get_variant(type) == null:
		return
	var cell_parameters : CellDrawerSingle = cells_drawer_parameters.get_variant(type)
	cell_parameters.draw_cells_arr(drawer, type, cells)
	pass
	
