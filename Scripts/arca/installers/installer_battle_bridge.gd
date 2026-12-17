extends ArcaInstaller

func install(container: ArcaContainer, ctx) -> void:
	var bridge : DataBridgeBattle = container.resolve(DataBridgeBattle)
	container.inject(bridge)
	pass
