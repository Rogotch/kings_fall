extends ArcaInstaller

const BATTLE_CONTROLLER_HERO        := preload("uid://cij26f3v28vli")
const STATE_MACHINE_HERO_ACTIONS    := preload("uid://duk84kuswcgeo")
const FACTORY_SM_HERO_ACTIONS       := preload("uid://dr3ux4qsvswab")
const ALL_HEROES_CONTROLLER         := preload("uid://dvur7mpxpfu80")

func install(container: ArcaContainer, ctx) -> void:
	container.bind(BATTLE_CONTROLLER_HERO)       .as_transient()
	container.bind(STATE_MACHINE_HERO_ACTIONS)   .as_transient()
	
	container.bind(ALL_HEROES_CONTROLLER)        .as_single()
	
	container.bind(FACTORY_SM_HERO_ACTIONS)      .as_single(func(c: ArcaContainer):
		return FACTORY_SM_HERO_ACTIONS           .new(c))
	pass
