@icon("uid://c16j4jtgd23bq")
class_name SkillVFX
extends Node2D

signal hitted
signal finished

@export var player: AnimationPlayer

func Run() -> void:
	player.play("run")
	pass

func Ended() -> void:
	visible = false
	finished.emit()
	pass

func Hitted() -> void:
	hitted.emit()
	pass

func _on_player_animation_finished(anim_name: StringName) -> void:
	Ended()
	pass # Replace with function body.
