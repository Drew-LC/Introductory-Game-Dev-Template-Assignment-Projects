extends Control

# Variables

@export var door_knob : TextureButton

@export var comment_bar: ColorRect
@onready var left_scene = "uid://cojxgabh7qf4n"
@onready var right_scene = "uid://cq0bokrx80qx7"
@export var popup: Control

# Navigation.

func _on_left_arrow_pressed() -> void:
	get_tree().change_scene_to_file(left_scene)

func _on_right_arrow_pressed() -> void:
	get_tree().change_scene_to_file(right_scene)

# Prop interactions.

func _on_door_knob_pressed() -> void:
	AudioManager.play_sound("Key")
	# Is the player using the blue key?
	if GlobalStats.selected_item_name == "blue_key":
		# If so, remove it, and twist the knob once.
		GlobalBus.delete_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(door_knob, "rotation", 1.0, 0.25).finished
		# Reset all global variables and show the pop-up.
		GlobalStats.set_default()
		popup.show()
	else:
		# If not, return whatever item the player is holding, and twist the knob twice.
		GlobalBus.return_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(door_knob, "rotation", 1.0, 0.25).finished
		await create_tween().tween_property(door_knob, "rotation", 0.0, 0.25).finished
		comment_bar.play_comment(tr("KEY_COMM_LOCKED"))
