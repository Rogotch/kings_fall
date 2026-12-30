class_name AllCharactersController
extends    RefCounted

signal character_died(character : BaseCharacter)

var spawner           : CharactersFactory
var battle_params     : BattleSceneParameters
var battle_service    : BattleService

var characters_all    : Array[BaseCharacter]

static func get_dependencies() -> Array:
	return [
			CharactersFactory,
			BattleSceneParameters,
			BattleService,
		]

func _init(
		characters_spawner  : CharactersFactory,
		battle_parameters   : BattleSceneParameters,
		battle              : BattleService,
	) -> void:
	spawner        = characters_spawner
	battle_params  = battle_parameters
	battle_service = battle
	pass

func SpawnSquadsByParams() -> void:
	spawn_squads(battle_service.squad_player, true)
	spawn_squads(battle_service.squad_enemy, false)
	pass

func CharacterDied(character : BaseCharacter) -> void:
	character_died.emit()
	pass

func spawn_squads(squad : SquadData, is_player : bool) -> void:
	var used_cells : Array[Vector2i]
	for spawn_data in squad.squad_members:
		var character_data : CharacterData = spawn_data.GetCharacterForSpawn()
		var spawn_position : Vector2i
		var spawn_rects : Array[SpawnRect] = 	battle_params.battle_field_parameters.GetCommonSpawnRects(is_player)
		
		var selected_rect       : SpawnRect = spawn_rects.pick_random()
		
		var spawn_cells         : Array[Vector2i] = selected_rect.GetAllCells()
		while true:
			spawn_position = spawn_cells.pick_random()
			if !used_cells.has(spawn_position):
				used_cells.append(spawn_position)
				break
		var field_direction     : Vector2i  = selected_rect.direction
		#if is_player:
		#	spawn_position = (selected_rect.size * field_direction - field_direction) - spawn_data.spawn_position
		#else:
		#	spawn_position = spawn_data.spawn_position
		var character : BaseCharacter = spawner.spawn(character_data, spawn_position, field_direction, is_player)
		characters_all.append(character)
		connect_character(character)
	pass

func GetAliveCharactersPlayer() -> Array[BaseCharacter]:
	var characters : Array[BaseCharacter] = get_characters_team(characters_all, true)
	return get_characters_alive(characters, true)
	pass

func GetAliveCharactersEnemy() -> Array[BaseCharacter]:
	var characters : Array[BaseCharacter] = get_characters_team(characters_all, false)
	return get_characters_alive(characters, true)
	pass

func get_characters_team(characters : Array[BaseCharacter], player_team : bool) -> Array[BaseCharacter]:
	return characters.filter(func(character : BaseCharacter): return character.IsPlayer() == player_team)
	pass

func get_characters_alive(characters : Array[BaseCharacter], alive_flag : bool) -> Array[BaseCharacter]:
	return characters.filter(func(character : BaseCharacter): return character.IsAlive() == alive_flag)
	pass

func connect_character(character : BaseCharacter) -> void:
	pass
