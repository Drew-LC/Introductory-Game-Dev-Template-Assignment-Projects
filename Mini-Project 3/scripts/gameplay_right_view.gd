extends Control

# Please note: this is the most complicated location, and you do not need to replicate this puzzle.
# The player is meant to put four flowers in a row in the correct order in order to unlock the lamp cord.

# Variables

@export var window_knob: TextureButton
@export var window_lock: TextureRect
@export var left_left_side: Button
@export var left_right_side: Button
@export var right_left_side: Button
@export var right_right_side: Button
@export var lamp_tug_item: TextureButton

@export var comment_bar: ColorRect
@onready var left_scene = "uid://cgf04uiltipup"
@onready var right_scene = "uid://brr0h8gm2cckt"

@onready var final_window_pos := window_lock.position.y - (window_lock.size.y * 0.85)
# This is the correct solution to the puzzle.
@onready var right_flowers = ["orange_flower", "green_flower", "purple_flower", "blue_flower"]

# Navigation.

func _on_left_arrow_pressed() -> void:
	get_tree().change_scene_to_file(left_scene)

func _on_right_arrow_pressed() -> void:
	get_tree().change_scene_to_file(right_scene)

# Load and save.

func _ready() -> void:
	# Keep track of what flowers go on which side of the two windows.
	var flower_sides = [left_left_side, left_right_side, right_left_side, right_right_side]
	# For each side of the two windows, add in the saved flowers.
	for i in len(flower_sides):
		flower_sides[i].get_child(0).queue_free()
		GlobalBus.placed_item.emit(GlobalStats.current_flowers[i], flower_sides[i])
	# If the player already unlocked the window, keep the window open.
	if GlobalStats.unlocked_window:
		window_lock.position.y = final_window_pos
	# If the player already put in the flowers correctly, show the lamp cord.
	if GlobalStats.all_flowers_right:
		lamp_tug_item.position.y = 0.0
	# If the player already picked up the lamp cord, delete it.
	if "lamp_tug" in GlobalStats.found_items:
		lamp_tug_item.queue_free()

# Prop interactions.

func _on_window_knob_pressed() -> void:
	AudioManager.play_sound("Key")
	# Is the player correctly using the green key?
	if GlobalStats.selected_item_name == "green_key":
		# If so, remove it, and unlock the window.
		GlobalBus.delete_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(window_knob, "rotation", 1.0, 0.25).finished
		GlobalStats.unlocked_window = true
		create_tween().tween_property(window_lock, "position:y", final_window_pos, 0.25)
	else:
		# If not, return whatever item the player was using to their inventory.
		GlobalBus.return_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(window_knob, "rotation", 1.0, 0.25).finished
		await create_tween().tween_property(window_knob, "rotation", 0.0, 0.25).finished
		comment_bar.play_comment(tr("KEY_COMM_LOCKED"))

# When the player is using an item on the left window's left side, keep track of what item was put there, if anything.
func _on_left_left_side_pressed() -> void:
	match GlobalStats.selected_item_name:
		"orange_flower", "blue_flower", "green_flower", "purple_flower":
			GlobalStats.current_flowers[0] = GlobalStats.selected_item_name
			if GlobalStats.selected_item_name == "orange_flower":
				check_flowers()
			GlobalBus.placed_item.emit(GlobalStats.selected_item_name, left_left_side)
		_:
			GlobalStats.current_flowers[0] = ""

# When the player is using an item on the left window's right side, keep track of what item was put there, if anything.
func _on_left_right_side_pressed() -> void:
	match GlobalStats.selected_item_name:
		"green_flower", "blue_flower", "orange_flower", "purple_flower":
			GlobalStats.current_flowers[1] = GlobalStats.selected_item_name
			if GlobalStats.selected_item_name == "green_flower":
				check_flowers()
			GlobalBus.placed_item.emit(GlobalStats.selected_item_name, left_right_side)
		_:
			GlobalStats.current_flowers[1] = ""

# When the player is using an item on the right window's left side, keep track of what item was put there, if anything.
func _on_right_left_side_pressed() -> void:
	match GlobalStats.selected_item_name:
		"purple_flower", "blue_flower", "orange_flower", "green_flower":
			GlobalStats.current_flowers[2] = GlobalStats.selected_item_name
			if GlobalStats.selected_item_name == "purple_flower":
				check_flowers()
			GlobalBus.placed_item.emit(GlobalStats.selected_item_name, right_left_side)
		_:
			GlobalStats.current_flowers[2] = ""

# When the player is using an item on the right window's right side, keep track of what item was put there, if anything.
func _on_right_right_side_pressed() -> void:
	match GlobalStats.selected_item_name:
		"blue_flower", "orange_flower", "green_flower", "purple_flower":
			GlobalStats.current_flowers[3] = GlobalStats.selected_item_name
			if GlobalStats.selected_item_name == "blue_flower":
				check_flowers()
			GlobalBus.placed_item.emit(GlobalStats.selected_item_name, right_right_side)
		_:
			GlobalStats.current_flowers[3] = ""

# Confirm that the currently placed flowers match the solution. If so, reveal the lamp cord.
func check_flowers():
	var flower_solution = true
	for i in len(right_flowers):
		if GlobalStats.current_flowers[i] != right_flowers[i]:
			flower_solution = false
	GlobalStats.all_flowers_right = flower_solution
	if flower_solution and lamp_tug_item:
		create_tween().tween_property(lamp_tug_item, "position:y", 0.0, 0.25)
