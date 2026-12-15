@icon("uid://duwh164x83a1l")
class_name HeroData
extends Resource

@export_file_path("*.tscn") var hero_scene  : String
@export_file_path("*.tscn") var hero_visual : String

@export var avatar_texture : Texture2D
@export var skills         : Array[BaseSkill]
