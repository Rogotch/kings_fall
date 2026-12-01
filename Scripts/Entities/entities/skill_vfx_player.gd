@icon("uid://citkhxgu8wmil")
class_name SkillsVFXPlayer
extends Node2D

const PLAYERS : Dictionary[SkillVFXPlayerSetting.PLAYING_TARGETS, GDScript] = {
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_SELECTED_CELL           : OnSelectedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_FOCUSED_CELL       : OnEachFocusedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_AFFECTED_CELL      : OnEachAffectedCell,
	SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_AFFECTED_CHARACTER : OnEachAffectedCell,
	#SkillVFXPlayerSetting.PLAYING_TARGETS.ON_EACH_AFFECTED_CHARACTER : OnEachAffectedCharacter,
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
	signal hitted(on_target : Vector2i)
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
	
	func play_effect_on_cell(on_cell : Vector2i, vfx_settings : SkillVFXPlayerSetting) -> SkillVFX:
		var effect = get_effect(vfx_settings.vfx_scene)
		effect.position = move_system.GetPositionByMap(on_cell)
		effect.hitted.connect(effect_hitted.bind(on_cell))
		
		if vfx_settings.randomed_speed_scale:
			var speed_scale  : float = vfx_settings.GetRandSpeedScale()
			effect.SetSpeedScale(speed_scale)
		
		if vfx_settings.randomed_delay:
			var effect_delay : float = vfx_settings.GetRandDelay()
			effect.DelayedRun(effect_delay)
		else:
			effect.Run()
		
		return effect
		pass
	
	func effect_finished(effect : SkillVFX) -> void:
		finished.emit()
		pass
	
	func effect_hitted(on_cell : Vector2i) -> void:
		hitted.emit(on_cell)
		pass
	
	func get_effect(effect_path : String) -> SkillVFX:
		var effect_ps : PackedScene = preloader.GetPreloaded(effect_path)
		var effect    : SkillVFX    = effect_ps.instantiate()
		player.add_child(effect)
		effect.finished.connect(effect_finished.bind(effect))
		return effect
		pass
	pass

class OnSelectedCell          extends VFXPlayer:
	func Play(context : SkillContext, vfx_settings : SkillVFXPlayerSetting) -> void:
		play_effect_on_cell(context.selected_cell, vfx_settings)
		pass
	
	func effect_finished(effect : SkillVFX) -> void:
		effect.queue_free()
		super.effect_finished(effect)
		pass
	pass

class OnMultipleCells         extends VFXPlayer:
	var effects : Array[SkillVFX]
	func play_on_cells(cells : Array[Vector2i], vfx_settings : SkillVFXPlayerSetting) -> void:
		for cell in cells:
			var effect : SkillVFX = play_effect_on_cell(cell, vfx_settings)
			effects.append(effect)
		pass
	
	func effect_finished(effect : SkillVFX) -> void:
		effects.erase(effect)
		effect.queue_free()
		if effects.is_empty():
			super.effect_finished(effect)
		pass
	pass

class OnEachFocusedCell       extends OnMultipleCells:
	func Play(context : SkillContext, vfx_settings : SkillVFXPlayerSetting) -> void:
		play_on_cells(context.focused_cells, vfx_settings)
		pass
	pass

class OnEachAffectedCell      extends OnMultipleCells:
	func Play(context : SkillContext, vfx_settings : SkillVFXPlayerSetting) -> void:
		play_on_cells(context.affected_cells, vfx_settings)
		pass
	pass

#class OnEachAffectedCharacter extends VFXPlayer:
	#pass

class OnOwnerCharacter        extends VFXPlayer:
	pass
