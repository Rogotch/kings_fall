class_name PreloaderService
extends RefCounted

#signal loading
signal loaded(path : String)

var load_queue      : Array[String]
var loaded_cache    : Dictionary[String, RefCounted]
var current_loading : String

#static func get_dependencies() -> Array:
	#return 	[
		##Dependency,
			#]
#
#func _init(
		##_dependency : Dependency,
	#) -> void:
	##dependency = _dependency
	#pass

func request_batch(pathes : Array[String]) -> void:
	for path in pathes:
		if loaded_cache.has(path) || path == current_loading || load_queue.has(path):
			continue
		load_queue.append(path)
	pass

func physics_tick(_delta : float) -> void:
	if current_loading.is_empty():
		if load_queue.is_empty():
			return
		start_loading(load_queue.pop_front())
		return
	check_loading_status()
	pass

func start_loading(path : String) -> void:
	current_loading = path
	var loading_error : Error = ResourceLoader.load_threaded_request(current_loading, "", true)
	if  loading_error != OK:
		push_error("Не удалось начать загрузку %s" % current_loading)
		current_loading = ""
	pass

func check_loading_status() -> void:
	var progress : Array = []
	var status : ResourceLoader.ThreadLoadStatus = ResourceLoader.load_threaded_get_status(current_loading, progress)
	
	match status:
		ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			pass
		ResourceLoader.THREAD_LOAD_LOADED:
			var res = ResourceLoader.load_threaded_get(current_loading)
			loaded_cache[current_loading] = res
			loaded.emit(current_loading)
			current_loading = ""
		ResourceLoader.THREAD_LOAD_FAILED, ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
			push_error("Ошибка загрузки %s" % current_loading)
			current_loading = ""
	pass

func IsLoaded(path : String) -> bool:
	return loaded_cache.has(path)
	pass

func IsInLoadingQueue(path : String) -> bool:
	return load_queue.has(path)
	pass

func AddToLoadingQueue(path : String) -> void:
	if !path.is_empty() && !IsLoaded(path) && !IsInLoadingQueue(path):
		load_queue.append(path)
	pass

func AddToLoadingQueueBanch(pathes : Array[String]) -> void:
	for path in pathes:
		AddToLoadingQueue(path)
	pass

func GetPreloaded(path : String) -> RefCounted:
	return loaded_cache[path]
	pass

func WaitLoading(path : String) -> RefCounted:
	while !IsLoaded(path) && IsInLoadingQueue(path):
		await loaded
	return loaded_cache[path]
	pass
