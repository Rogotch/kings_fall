@icon("uid://cl0hpcvudyj4a")
class_name RunConfigsBattle
extends Resource

@export var camera_lerp_weight : float
@export var camera_drag_hold_timer : float = 0.1
# При фокусе клетки абилкой, как далеко камера должна уезжать от персонажа. 1 - прямо на клетке, 0 - на персонаже
@export var camera_focus_position : float = 0.5
