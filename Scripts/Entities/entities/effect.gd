@icon("uid://c16j4jtgd23bq")
class_name SkillVFX
extends Node2D

signal hitted
signal finished

@export var player: AnimationPlayer

func _ready() -> void:
	visible = false
	pass

func Run() -> void:
	visible = true
	player.play("run")
	pass

func DelayedRun(delay : float) -> void:
	var tween : Tween = create_tween()
	tween.tween_interval(delay)
	tween.tween_callback(Run)
	tween.play()
	pass

func SetSpeedScale(new_scale : float) -> void:
	player.speed_scale = new_scale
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
