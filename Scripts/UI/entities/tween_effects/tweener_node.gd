@tool
class_name TweenerNode
extends Node

@export var tweener : TweenEffect
@export var tweened_nodes : Dictionary[String, Node]

func set_tweener(new_tweener : TweenEffect) -> void:
	tweener = new_tweener
	tweener.nodes_updated(tweened_nodes)
	pass

func set_tweened_nodes(nodes : Dictionary[String, Node]) -> void:
	tweened_nodes = nodes
	if tweener != null:
		tweener.nodes_updated(tweened_nodes)
	pass
