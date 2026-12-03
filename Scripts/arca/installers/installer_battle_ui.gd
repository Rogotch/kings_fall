extends ArcaInstaller

const STATE_MACHINE_BATTLE_INTERFACE := preload("uid://od1dkuo3kv1t")
const SKILLS_PANEL_FACTORY_SM        := preload("uid://dlnqseteiggs4")
const SKILLS_PANEL_STATE_MACHINE     := preload("uid://f4gj7nyffqlh")

func install(container: ArcaContainer, ctx) -> void:
	var battle_ui : ContextBattleUI = ctx as ContextBattleUI
	
	container.bind(STATE_MACHINE_BATTLE_INTERFACE).as_single()
	container.bind(SKILLS_PANEL_FACTORY_SM).as_single(func(c: ArcaContainer): return SKILLS_PANEL_FACTORY_SM.new(c))
	container.bind(SKILLS_PANEL_STATE_MACHINE).as_transient()
	
	container.bind(BattleRoundLabel).from_instance(battle_ui.round_label)
	container.bind(ScenePathesBattleInterface).from_instance(battle_ui.scene_pathes_battle_interface)
	container.inject(battle_ui.round_label)
	
	for panel in battle_ui.skills_panels:
		container.inject(panel)
	pass
