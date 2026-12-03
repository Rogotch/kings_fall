#class_name Factory
extends RefCounted

var container   : ArcaContainer

func _init(arca_container: ArcaContainer) -> void:
	container = arca_container
	pass

func Create() -> Object:
	var obj : Object = container.resolve(Object)
	container.inject(obj, [])
	return obj
	pass
