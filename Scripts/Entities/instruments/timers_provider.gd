@icon("uid://d2dtx56bc65lv")
class_name TimersProvider
extends Node

#static func get_inject_dependencies() -> Array:
	#return [
		##Dependency,
		#]
#
#func inject_dependencies(
		##_dependency : Dependency,
		##_other      : some_class
	#) -> void:
	##dependency = _dependency
	##other      = _other
	#pass
#

func GetTimer(time : float) -> SceneTreeTimer:
	return get_tree().create_timer(time)
	pass
