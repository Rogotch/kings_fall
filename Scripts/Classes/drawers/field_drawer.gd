class_name FieldDrawer
extends Drawer

var   vertical_points  : Array
var horizontal_points  : Array

var battlefield_parameters : BattleFieldParameters : set = set_battlefield_parameters
 
var field_params : FieldDrawerParameters : 
	get:
		return parameters as FieldDrawerParameters
	set(value):
		return

func set_battlefield_parameters(params : BattleFieldParameters) -> void:
	if  battlefield_parameters != null && battlefield_parameters != params:
		battlefield_parameters.parameters_changed.disconnect(update_parameters)
	if  params != null && battlefield_parameters != params:
		params.parameters_changed.connect(update_parameters)
	battlefield_parameters = params
	pass

static func get_inject_dependencies() -> Array:
	return [
			ScenePathesBattle,
			MapDisplayer,
		]

func inject_dependencies(
		pathes_node        : ScenePathesBattle,
		displayer          : MapDisplayer,
		battlefield_params : BattleFieldParameters,
		params             : FieldDrawerParameters,
		) -> void:
	set_up(pathes_node.main_map, displayer, battlefield_params, params)
	pass

func set_up(
		_layer             : TileMapLayer,
		_drawer            : Node2D,
		battlefield_params : BattleFieldParameters,
		params             : FieldDrawerParameters,
	) -> void:
	layer                  = _layer
	drawer                 = _drawer
	parameters             = params
	battlefield_parameters = battlefield_params
	update_parameters.call_deferred()
	pass

func update_parameters() -> void:
	super.update_parameters()
	if battlefield_parameters == null || field_params == null || field_params.field_drawer == null:
		return
	field_params.field_drawer.update(drawer, battlefield_parameters)
	pass

func draw() -> void:
	if battlefield_parameters == null || field_params == null || field_params.field_drawer == null:
		return
	field_params.field_drawer.draw(drawer, battlefield_parameters)
	pass
