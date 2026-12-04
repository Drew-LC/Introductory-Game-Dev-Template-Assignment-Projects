extends Node2D

# This script is not needed at all: this is just used to exit back to the compilation's main screen.

func _on_exit_button_pressed() -> void:
	# This goes back to this compilation's main screen.
	get_tree().change_scene_to_file("uid://bfdiu6jhkrary")
