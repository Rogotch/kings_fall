extends MarginContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_bookmarks() -> void:
	EditorDock
	var bookmark_list: ItemList
	var script_editor := EditorInterface.get_script_editor()
	if not script_editor or not script_editor.get_current_editor():
		bookmark_list.clear()
		return

	var code_editor: CodeEdit = script_editor.get_current_editor().get_base_editor()
	if code_editor == null or not code_editor.editable:
		bookmark_list.clear()
		return
	var lines: PackedInt32Array = code_editor.get_bookmarked_lines()
	pass
