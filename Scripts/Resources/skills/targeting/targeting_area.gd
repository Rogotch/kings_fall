class_name TargetingCellsArea
extends TargetingCells

@export var area :  SkillArea

func get_focused_cells(context : SkillContext) -> Array[Vector2i]:
	return area.GetCells(context)
	pass
