extends ArcaInstaller

# Mediator
const BATTLE_EVENTS        := preload("uid://bxnbp3hrlccg8")
const SERVICE_BATTLE       := preload("uid://ck1wa0af6cmcu")

const DATA_BRIDGE_BATTLE   := preload("uid://ccws3owo12qh6")
#const DATA_PROVIDER   := preload("uid://qqhw6e75poru")
const RUN_CONFIGS_UI       := preload("uid://dwdx5j4e8ndp1")
const RUN_CONFIGS_BATTLE   := preload("uid://dr6woaijs3488")

func install(container: ArcaContainer, ctx) -> void:
	var run_context : ContextGameRun = ctx as ContextGameRun
	
	container.bind(SERVICE_BATTLE)    .as_single()
	#container.bind(SERVICE_BATTLE)    .as_single(func(c : ArcaContainer): return SERVICE_BATTLE.new(c))
	container.bind(BATTLE_EVENTS)     .as_single()
	container.bind(DATA_BRIDGE_BATTLE).as_single()
	container.bind(RUN_CONFIGS_UI)    .from_instance(run_context.run_configs.ConfigUI)
	container.bind(RUN_CONFIGS_BATTLE).from_instance(run_context.run_configs.ConfigBattle)
	pass
