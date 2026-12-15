class_name BattleControllerHero
extends    RefCounted

var skills : SkillsManager

static func get_dependencies() -> Array:
	return 	[
		#Dependency,
			]

func _init(
		#_dependency : Dependency,
	) -> void:
	#dependency = _dependency
	pass
