@tool
extends MarginContainer

enum FORMAT_TYPES {
	NONE,
	RESOURCE,
	SCENE,
	SCRIPT,
	TEXT,
}

const FORMATS_RESOURCE : Array[String] = [
	"*.tres",
	"*.res",
]
const FORMATS_SCENE    : Array[String] = [
	"*.tscn",
]
const FORMATS_SCRIPT   : Array[String] = [
	"*.gd",
]
const FORMATS_TEXT     : Array[String] = [
	"*.txt",
]

@onready var line_edit: LineEdit = $content/content_box/line_box/LineEdit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func is_file_exist(path: String) -> bool:
	return ResourceLoader.exists(path)
	pass

func _on_line_edit_text_changed(new_text: String) -> void:
	if !is_file_exist(new_text):
		return
	match new_text:
		_ when check_masks(new_text, FORMATS_RESOURCE):
			print("resource")
		_ when check_masks(new_text, FORMATS_SCENE):
			print("scene")
		_ when check_masks(new_text, FORMATS_TEXT):
			print("text")
		_ when check_masks(new_text, FORMATS_SCRIPT):
			print("script")
	pass # Replace with function body.

func get_format_type(path : String) -> FORMAT_TYPES:
	match path:
		_ when check_masks(path, FORMATS_RESOURCE):
			return FORMAT_TYPES.RESOURCE
		_ when check_masks(path, FORMATS_SCENE):
			return FORMAT_TYPES.SCENE
		_ when check_masks(path, FORMATS_TEXT):
			return FORMAT_TYPES.TEXT
		_ when check_masks(path, FORMATS_SCRIPT):
			return FORMAT_TYPES.SCRIPT
	return FORMAT_TYPES.NONE
	pass

func check_masks(path : String, masks : Array[String]) -> bool:
	for mask in masks:
		if path.match(mask):
			return true
	return false
	pass

func open_script(path : String) -> void:
	var script : Script = load(path)
	if script == null:
		return
	EditorInterface.edit_script(script)
	pass

func _on_add_button_pressed() -> void:
	if !is_file_exist(line_edit.text):
		return
	var type : FORMAT_TYPES = get_format_type(line_edit.text)
	match type:
		FORMAT_TYPES.SCRIPT:
			open_script(line_edit.text)
	pass # Replace with function body.
