extends ArcaInstaller

# Character components
const CHARACTER_PREFAB              := preload("uid://c15p4go1jkf5u")
const CHARACTER_PARAMETERS          := preload("uid://vrlwhvgrgisa")

const TWEEN_MOVE_SERVICE            := preload("uid://8ireh7u52n2u")
const BATTLE_MOVE_SERVICE           := preload("uid://cs6uxoguct7df")

# Controllers
const CHARACTER_CONTROLLER_BASE     := preload("uid://dwoy6jyylt0tp")
const CHARACTER_CONTROLLER_PLAYER   := preload("uid://dy3j3w1apaj2o")

# State Machines
const STATE_MACHINE_CHARACTER       := preload("uid://t8fayspk5rf1")

# Factories
const CHARACTERS_SPAWNER            := preload("uid://bckc2k4qgnnrm")
const FACTORY_BATTLE_CHARACTERS_SM  := preload("uid://dv6vcjdv8bdaa")
const FACTORY_BATTLE_MOVEMENT       := preload("uid://bbrr5al44ne6p")
const FACTORY_CHARACTERS_PARAMETERS := preload("uid://x0r15bxhsww1")

func install(container: ArcaContainer, ctx) -> void:
	container.bind(STATE_MACHINE_CHARACTER)      .as_transient()
	
	container.bind(CHARACTER_PARAMETERS)         .as_transient()
	container.bind(CHARACTER_CONTROLLER_BASE)    .as_transient()
	container.bind(CHARACTER_CONTROLLER_PLAYER)  .as_transient()
	
	container.bind(BaseCharacter)                .as_transient(func():
		var character = CHARACTER_PREFAB.instantiate()
		return   character)
	
	container.bind(BATTLE_MOVE_SERVICE)          .as_transient(func():
		return TWEEN_MOVE_SERVICE.new())
	
	# Factories
	container.bind(FACTORY_CHARACTERS_PARAMETERS).as_single(func(c: ArcaContainer): return FACTORY_CHARACTERS_PARAMETERS .new(c))
	container.bind(FACTORY_BATTLE_MOVEMENT)      .as_single(func(c: ArcaContainer): return FACTORY_BATTLE_MOVEMENT       .new(c))
	container.bind(FACTORY_BATTLE_CHARACTERS_SM) .as_single(func(c: ArcaContainer): return FACTORY_BATTLE_CHARACTERS_SM  .new(c))
	
	container.bind(        CHARACTERS_SPAWNER)   .as_single(func(c: ArcaContainer): 
		var      spawner = CHARACTERS_SPAWNER.new(c)
		c.inject(spawner)
		return   spawner)
	pass
