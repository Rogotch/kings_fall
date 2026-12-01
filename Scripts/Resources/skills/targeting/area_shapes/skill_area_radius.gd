class_name SkillAreaRange
extends SkillArea

@export var radius : int

func GetCells(context : SkillContext) -> Array[Vector2i]:
	return context.move_system.GetAreaCells(context.selected_cell, radius, -1, true)
	pass
