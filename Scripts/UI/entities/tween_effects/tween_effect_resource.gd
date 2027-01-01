@icon("uid://cidc4b02qc6ej")
#@abstract
@tool
class_name TweenEffectResource
extends Resource

@export var nodes_keys : Array[String] : set = set_nodes_keys
@export var steps : Array[TweenStep] : set = set_steps
var nodes : Dictionary[String, Node]

func set_nodes_keys(new_keys : Array[String]) -> void:
	nodes_keys = new_keys
	for step in steps:
		if step == null: continue
		step.set_nodes_keys(nodes_keys)
	pass

func nodes_updated(new_nodes : Dictionary[String, Node]) -> void:
	nodes = new_nodes
	for step in steps:
		if step == null: continue
		step.set_nodes(nodes)
	pass

func run_tween(on_node : Node) -> void:
	pass

func set_steps(new_steps : Array[TweenStep]) -> void:
	steps = new_steps
	for step in steps:
		if step == null: continue
		step.set_nodes(nodes)
		step.set_nodes_keys(nodes_keys)
	pass
