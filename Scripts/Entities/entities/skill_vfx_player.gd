@icon("uid://citkhxgu8wmil")
class_name SkillsVFXPlayer
extends Node2D

const PLAYERS : Dictionary[SkillVFXPlayerSetting.PLAYING_TARGETS, GDScript] = {
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_SELECTED_CELL           : OnSelectedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_FOCUSED_CELL       : OnEachFocusedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_AFFECTED_CELL      : OnEachAffectedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_AFFECTED_CHARACTER : OnEachAffectedCharacter,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_OWNER_CHARACTER         : OnOwnerCharacter,
}

var preloader       : PreloaderService
var move_system     : BattleMoveSystem
var current_players : Array[VFXPlayer]

static func get_inject_dependencies() -> Array:
	return [
			PreloaderService,
			BattleMoveSystem,
		]

func inject_dependencies(
		preloader_s : PreloaderService,
		m_system    : BattleMoveSystem,
	) -> void:
	preloader   = preloader_s
	move_system = m_system
	pass

func PlaySkillMechanicsVFX(vfx_settings : SkillVFXPlayerSetting, context : SkillContext) -> VFXPlayer:
	var player : VFXPlayer = get_player_by_target_type(vfx_settings)
	player.finished.connect(player_ended.bind(player))
	current_players.append(player)
	player.Play(context, vfx_settings)
	return player
	pass

func get_player_by_target_type(vfx_settings : SkillVFXPlayerSetting) -> VFXPlayer:
	var player : VFXPlayer = PLAYERS[vfx_settings.playing_target].new(self, preloader, move_system)
	return player
	pass

func player_ended(player : VFXPlayer) -> void:
	current_players.erase(player)
	pass

@abstract
class VFXPlayer:
	signal finished
	
	var preloader   : PreloaderService
	var player      : SkillsVFXPlayer
	var move_system : BattleMoveSystem
	
	func _init(
			player_node : SkillsVFXPlayer,
			preloader_s : PreloaderService,
			move_sys    : BattleMoveSystem,
		) -> void:
		player      = player_node
		preloader   = preloader_s
		move_system = move_sys
		pass
	
	func Play(context : SkillContext, vfx_settings : SkillVFXPlayerSetting) -> void:
		pass
	
	func effect_finished() -> void:
		finished.emit()
		pass
	
	func get_effect(effect_path : String) -> SkillVFX:
		var effect_ps : PackedScene = preloader.GetPreloaded(effect_path)
		var effect    : SkillVFX    = effect_ps.instantiate()
		player.add_child(effect)
		effect.finished.connect(effect_finished)
		return effect
		pass
	pass

class OnSelectedCell          extends VFXPlayer:
	var effect : SkillVFX
	func Play(context : SkillContext, vfx_settings : SkillVFXPlayerSetting) -> void:
		effect = get_effect(vfx_settings.vfx_scene)
		effect.position = move_system.GetPositionByMap(context.selected_cell)
		effect.Run()
		pass
	
	func effect_finished() -> void:
		effect.queue_free()
		super.effect_finished()
		pass
	pass

class OnEachFocusedCell       extends VFXPlayer:
	pass

class OnEachAffectedCell      extends VFXPlayer:
	pass

class OnEachAffectedCharacter extends VFXPlayer:
	pass

class OnOwnerCharacter        extends VFXPlayer:
	pass
