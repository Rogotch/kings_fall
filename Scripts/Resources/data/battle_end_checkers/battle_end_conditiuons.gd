@abstract
class_name BattleEndConditions
extends Resource

enum CONDITIONS_TYPES {
	TEAM_DEATH_ENEMY,
	TEAM_DEATH_PLAYER,
	CHARACTER_DEATH,
	ZONE_OCCUPIED,
	ZONE_LOST,
}

func Check() -> bool:
	return false
	pass
