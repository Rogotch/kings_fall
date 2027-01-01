@tool
class_name TS_Property
extends TweenStep

var target_node        : String
var modifying_property : String : set = set_modifying_property


#@export var property_name : NodePath
@export var duration      : float
@export_storage var final_value   

@export var modificators  : Array[TweenPropertyModificator]

func _get_property_list() -> Array[Dictionary]:
	var properties : Array[Dictionary]
	properties.append_array([
		{
			"name"  : "target_node",
			"type"  : TYPE_STRING,
			"usage" : PROPERTY_USAGE_EDITOR + PROPERTY_USAGE_STORAGE,
			"hint"  : PROPERTY_HINT_ENUM,
			"hint_string": get_target_nodes_options(),
		},
		{
			"name"  : "modifying_property",
			"type"  : TYPE_STRING,
			"usage" : PROPERTY_USAGE_EDITOR + PROPERTY_USAGE_STORAGE,
			"hint"  : PROPERTY_HINT_ENUM_SUGGESTION,
			"hint_string": get_properties_options(),
		},
	])
	
	var source_node : Node = get_target_node()
	if  source_node != null && source_node.get_indexed(modifying_property) != null:
		properties.append(
			{
				"name"  : "final_value",
				"type"  : typeof(source_node.get_indexed(modifying_property)),
				"usage" : PROPERTY_USAGE_EDITOR + PROPERTY_USAGE_STORAGE,
				#"hint"  : PROPERTY_HINT_ENUM_SUGGESTION,
				#"hint_string": get_properties_options(),
			},)
	return properties
	pass

func set_modifying_property(property : StringName) -> void:
	modifying_property = property
	notify_property_list_changed()
	pass

func set_target_node(node_key : String) -> void:
	target_node = node_key
	notify_property_list_changed()
	pass

func get_target_node() -> Node:
	if  !nodes.has(target_node) ||\
		(nodes.has(target_node) && nodes[target_node] == null):
		return null
	return nodes[target_node]
	pass

func get_target_nodes_options() -> String:
	return GlobalMethods.get_enum_line_from_strings_arr(nodes_keys)
	pass

#func get_target_property_path() -> String:
#	return NodePath(modifying_property).get_as_property_path()
#	pass

func get_properties_options() -> String:
	#return ""
	var source_node : Node = get_target_node()
	if  source_node == null:
		return ""
	var properties : Array[Dictionary] = source_node.get_property_list()
	var final_keys : Array[String]
	for property in properties:
		final_keys.append(property.name)
	return GlobalMethods.get_enum_line_from_strings_arr(final_keys)
	pass

func modify_tween(tween : Tween) -> Tween:
	var tweener : PropertyTweener = tween.tween_property(
		get_target_node(),
		modifying_property,
		final_value,
		duration)
	
	for mod in modificators:
		tweener = mod.modify_tween(tweener)
	return tween
	pass
