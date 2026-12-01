extends ArcaInstaller

func install(container: ArcaContainer, ctx) -> void:
	var battle_ui : ContextBattleUI = ctx as ContextBattleUI
	
	container.bind(BattleRoundLabel).from_instance(battle_ui.round_label)
	container.bind(ScenePathesBattleInterface).from_instance(battle_ui.scene_pathes_battle_interface)
	container.inject(battle_ui.round_label)
	
	for panel in battle_ui.character_panels:
		container.inject(panel)
		container.inject(panel.skills_container)
	pass
