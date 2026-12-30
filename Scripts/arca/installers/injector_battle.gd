extends ArcaInstaller

func install(container: ArcaContainer, ctx) -> void:
	var bridge         : DataBridgeBattle = container.resolve(DataBridgeBattle)
	var battle_service : BattleService    = container.resolve(BattleService)
	container.inject(bridge)
	container.inject(battle_service, [container])
	pass
