extends ArcaInstaller

const PRELOADER_SERVICE := preload("uid://c0bjynpa4n5gj")

func install(container: ArcaContainer, ctx) -> void:
	container.bind(PRELOADER_SERVICE).as_single()
	pass
