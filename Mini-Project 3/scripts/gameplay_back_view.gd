extends Control

# Variables

@export var safe_knob: TextureButton
@export var left_portrait: TextureButton
@export var right_portrait: TextureButton
@export var green_key : TextureButton
@export var blue_key: TextureButton
@export var safe: TextureButton

@export var comment_bar: ColorRect
@onready var left_scene = "uid://cq0bokrx80qx7"
@onready var right_scene = "uid://cojxgabh7qf4n"

@onready var right_portrait_final_rot = -30.0

# Navigation.

func _on_left_arrow_pressed() -> void:
	get_tree().change_scene_to_file(left_scene)

func _on_right_arrow_pressed() -> void:
	get_tree().change_scene_to_file(right_scene)

# Load and save.

func _ready() -> void:
	# If the player already flipped the left portrait, keep it flipped.
	if GlobalStats.flipped_left_portrait:
		left_portrait.button_pressed = true
	# If the player already moved the right portrait, keep it moved.
	if GlobalStats.moved_right_portrait:
		right_portrait.rotation = right_portrait_final_rot
	# If the player already unlocked the safe, keep it unlocked and show the blue key.
	if GlobalStats.unlocked_safe:
		safe.disabled = true
		safe_knob.hide()
		blue_key.show()
	# If the player already picked up the green and blue keys respectively, remove them.
	if "green_key" in GlobalStats.found_items:
		green_key.queue_free()
	if "blue_key" in GlobalStats.found_items:
		blue_key.queue_free()

# Prop interactions.

func _on_left_portrait_toggled(toggled_on: bool) -> void:
	# First, record the left portrait's toggled_on, i.e. is it flipped or not.
	GlobalStats.flipped_left_portrait = toggled_on
	# Second, is the green key still not picked up? If not, don't run the code to prevent crashing.
	if green_key:
		# If flipped over, show the green key.
		if toggled_on:
			green_key.show()
		else:
			# If not, hide the green key.
			green_key.hide()

func _on_right_portrait_pressed() -> void:
	# When the right portrait is clicked on, record it, rotate it appropriately, and prevent it from being clicked on.
	GlobalStats.moved_right_portrait = true
	right_portrait.rotation = right_portrait_final_rot
	right_portrait.disabled = true

func _on_safe_knob_pressed() -> void:
	AudioManager.play_sound("Key")
	# Is the player using the red key?
	if GlobalStats.selected_item_name == "red_key":
		# If so, remove it, turn the knob, unlock the safe, and show the contained blue key.
		GlobalBus.delete_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(safe_knob, "rotation", 1.0, 0.25).finished
		GlobalStats.unlocked_safe = true
		safe.disabled = true
		safe_knob.hide()
		blue_key.show()
	else:
		# If not, put the held item back to the inventory and twist the knob twice.
		GlobalBus.return_item.emit(GlobalStats.selected_item_name)
		await create_tween().tween_property(safe_knob, "rotation", 1.0, 0.25).finished
		await create_tween().tween_property(safe_knob, "rotation", 0.0, 0.25).finished
		comment_bar.play_comment(tr("KEY_COMM_LOCKED"))
