@tool
class_name TS_Property
extends TweenStep

var target_node : String

@export var property_name : NodePath
@export var final_value   : Variant
@export var duration      : float

@export var modificators  : Array[TweenPropertyModificator]

func _get_property_list() -> Array[Dictionary]:
	var properties : Array[Dictionary]
	properties.append({
		"name": "target_node",
		"type": TYPE_STRING,
		"hint": PROPERTY_HINT_ENUM_SUGGESTION,
		"hint_string": get_target_nodes_options(),
	})
	return properties
	pass

func get_target_node() -> Node:
	if  !nodes.has(target_node) ||\
		(nodes.has(target_node) && nodes[target_node] == null):
		return null
	return nodes[target_node]
	pass

func get_target_nodes_options() -> String:
	return GlobalMethods.get_enum_line_from_keys_arr(nodes.keys())
	pass

func modify_tween(tween : Tween) -> Tween:
	var tweener : PropertyTweener = tween.tween_property(get_target_node(), property_name, final_value, duration)
	for mod in modificators:
		tweener = mod.modify_tween(tweener)
	return tween
	pass
