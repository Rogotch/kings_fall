@tool
class_name FieldDrawerParameters
extends DrawerParameters

@export var field_drawer : FieldDrawerSingle : set = set_field_drawer
#func get_field_drawer()

func set_field_drawer(new_drawer : FieldDrawerSingle) -> void:
	if  field_drawer != null && field_drawer != new_drawer:
		field_drawer.parameters_changed.disconnect(parameters_changed.emit)
	if  field_drawer != new_drawer:
		field_drawer  = new_drawer
		if  field_drawer != null:
			field_drawer.parameters_changed.connect(parameters_changed.emit)
	parameters_changed.emit()
	pass
