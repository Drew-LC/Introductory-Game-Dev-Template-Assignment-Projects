extends TextureRect

@onready var menu = "uid://ceqdvefsl83vv"

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file(menu)
