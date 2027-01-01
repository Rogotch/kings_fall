@abstract
@tool
class_name TweenStep
extends Resource

@abstract
func modify_tween(tween : Tween) -> Tween

@export var nodes_keys : Array[String] : set = set_nodes_keys

var nodes : Dictionary[String, Node]

func set_nodes_keys(new_keys : Array[String]) -> void:
	nodes_keys = new_keys
	notify_property_list_changed()
	pass

func set_nodes(new_nodes : Dictionary[String, Node]) -> void:
	nodes = new_nodes
	notify_property_list_changed()
	pass
