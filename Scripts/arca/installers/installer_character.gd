extends ArcaInstaller

# Factories
const FACTORY_SKILLS_CONTEXT        := preload("uid://sjjbxcosx47h")
const FACTORY_SKILLS_WARPED         := preload("uid://d231oojv60465")
const FACTORY_SKILLS_MANAGERS       := preload("uid://b1wves51q0i2d")

const SKILL_CONTEXT                 := preload("uid://c7sbqne2loa34")
const SKILL_CONTEXT_CHARACTER       := preload("uid://ni5bx4lct4cu")
const SKILL_CONTEXT_HERO            := preload("uid://57mshtw4okkn")

func install(container: ArcaContainer, ctx) -> void:
	container.bind(SKILL_CONTEXT)          .as_transient()
	container.bind(SKILL_CONTEXT_CHARACTER).as_transient()
	container.bind(SKILL_CONTEXT_HERO)     .as_transient()
	
	# Factories
	container.bind(FACTORY_SKILLS_CONTEXT) .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_CONTEXT .new(c))
	container.bind(FACTORY_SKILLS_WARPED)  .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_WARPED  .new(c))
	container.bind(FACTORY_SKILLS_MANAGERS).as_single(func(c: ArcaContainer): return FACTORY_SKILLS_MANAGERS.new(c))
	pass
