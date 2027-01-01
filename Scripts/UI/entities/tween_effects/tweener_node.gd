@tool
class_name TweenerNode
extends Node

@export var tweener : TweenEffectResource : set = set_tweener
@export_tool_button("Update")
var update_button   : Callable = notify_property_list_changed
#@export 
var tweened_nodes   : Dictionary[String, NodePath] : set = set_tweened_nodes
var converted_nodes : Dictionary[String, Node]
var nodes_keys      : Array[String]

func _get_property_list() -> Array[Dictionary]:
	var properties : Array[Dictionary]
	properties.append_array([
		{
			"name"  : "tweened_nodes",
			"type"  : TYPE_DICTIONARY,
			"usage" : PROPERTY_USAGE_EDITOR + PROPERTY_USAGE_STORAGE,
			"hint"  : PROPERTY_HINT_TYPE_STRING,
			"hint_string": "%d/%d:%s;%d/%d:%s" % [
				TYPE_STRING,
				PROPERTY_HINT_ENUM,
				get_node_keys(),
				
				TYPE_NODE_PATH,
				PROPERTY_HINT_NODE_PATH_VALID_TYPES,
				"Node",
				],
			#"hint_string": get_target_nodes_options(),
		}])
	#	{
	#		"name"  : "modifying_property",
	#		"type"  : TYPE_STRING,
	#		"usage" : PROPERTY_USAGE_EDITOR + PROPERTY_USAGE_STORAGE,
	#		"hint"  : PROPERTY_HINT_ENUM_SUGGESTION,
	#		"hint_string": get_properties_options(),
	#	},
	#])
	return properties
	pass


func set_tweener(new_tweener : TweenEffectResource) -> void:
	if tweener != null && tweener != new_tweener:
		tweener.changed.disconnect(update_nodes_keys)
	if new_tweener != null && tweener != new_tweener:
		new_tweener.changed.connect(update_nodes_keys)
	tweener = new_tweener
	if tweener != null:
		tweener.nodes_updated(converted_nodes)
	pass

func set_tweened_nodes(nodes : Dictionary[String, NodePath]) -> void:
	tweened_nodes = nodes
	convert_nodes()
	if tweener != null:
		tweener.nodes_updated(converted_nodes)
	pass

func convert_nodes() -> void:
	converted_nodes.clear()
	for key in tweened_nodes:
		if tweened_nodes[key] == null: continue
		converted_nodes[key] = get_node(tweened_nodes[key])
	pass

func update_nodes_keys() -> void:
	#notify_property_list_changed()
	pass

func get_node_keys() -> String:
	var keys : Array[String]
	if tweener != null:
		keys = tweener.nodes_keys
		return GlobalMethods.get_enum_line_from_strings_arr(keys)
	return ""
	pass
