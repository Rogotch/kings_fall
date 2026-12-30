@abstract
@tool
class_name TweenStep
extends Resource

@abstract
func modify_tween(tween : Tween) -> Tween

var nodes : Dictionary[String, Node]

func set_nodes(new_nodes : Dictionary[String, Node]) -> void:
	nodes = new_nodes
	notify_property_list_changed()
	pass
