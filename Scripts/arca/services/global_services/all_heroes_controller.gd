class_name AllHeroesController 
extends RefCounted

var factory_battle_controllers : FactoryBattleControllers
var battle_service             : BattleService

var hero_player : BattleControllerHero
var hero_enemy  : BattleControllerHero

static func get_dependencies() -> Array:
	return [
			FactoryBattleControllers,
			BattleService,
		]

func _init(
		controllers_factory : FactoryBattleControllers,
		_battle_service     : BattleService,
	) -> void:
	factory_battle_controllers = controllers_factory
	battle_service             = _battle_service
	pass

func create_hero(squad_data : SquadData) -> BattleControllerHero:
	var hero_data : HeroData = squad_data.hero_data
	if hero_data == null:
		return null
	return factory_battle_controllers.CreateControllerHero(hero_data)
	pass

func CreateHeroes() -> void:
	hero_player = create_hero(battle_service.squad_player)
	hero_enemy  = create_hero(battle_service.squad_enemy)
	pass

func Cooldown() -> void:
	hero_player.skills_manager.Cooldown()
	hero_enemy.skills_manager.Cooldown()
	pass
