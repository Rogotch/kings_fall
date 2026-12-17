extends ArcaInstaller

# Factories
const FACTORY_SKILLS_CONTEXT        := preload("uid://sjjbxcosx47h")
const FACTORY_SKILLS_WARPED         := preload("uid://d231oojv60465")
const FACTORY_SKILLS_MANAGERS       := preload("uid://b1wves51q0i2d")
const FACTORY_SKILLS_STATUS         := preload("uid://hbb664vlmbjs")

# Skills
const SKILL_CONTEXT                 := preload("uid://c7sbqne2loa34")
const SKILL_CONTEXT_CHARACTER       := preload("uid://ni5bx4lct4cu")
const SKILL_CONTEXT_HERO            := preload("uid://57mshtw4okkn")

const SKILL_STATUS                  := preload("uid://86deo768x4ww")
const WARPED_SKILL_CHARACTER        := preload("uid://cyq4ft82kqnkf")
const WARPED_SKILL_HERO             := preload("uid://c55h4k3vtxo3n")

const SKILLS_MANAGER                := preload("uid://3c7hublju527")
const SKILLS_MANAGER_CHARACTER      := preload("uid://dr81un4i6y72a")
const SKILLS_MANAGER_HERO           := preload("uid://c28jwepfm7ny")

func install(container: ArcaContainer, ctx) -> void:
	container.bind(SKILL_CONTEXT)                .as_transient()
	container.bind(SKILL_CONTEXT_CHARACTER)      .as_transient()
	container.bind(SKILL_CONTEXT_HERO)           .as_transient()
	
	container.bind(SKILLS_MANAGER)               .as_transient()
	container.bind(SKILLS_MANAGER_CHARACTER)     .as_transient()
	container.bind(SKILLS_MANAGER_HERO)          .as_transient()
	
	container.bind(SKILL_STATUS)                 .as_transient()
	container.bind(WARPED_SKILL_CHARACTER)       .as_transient()
	container.bind(WARPED_SKILL_HERO)            .as_transient()
	
	# Factories
	container.bind(FACTORY_SKILLS_STATUS)        .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_STATUS  .new(c))
	container.bind(FACTORY_SKILLS_CONTEXT)       .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_CONTEXT .new(c))
	container.bind(FACTORY_SKILLS_WARPED)        .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_WARPED  .new(c))
	container.bind(FACTORY_SKILLS_MANAGERS)      .as_single(func(c: ArcaContainer): return FACTORY_SKILLS_MANAGERS.new(c))
	pass
