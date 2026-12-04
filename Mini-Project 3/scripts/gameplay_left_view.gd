extends Control

# Variables

@export var lamp_shade: TextureButton
@export var lamp_tug_button: TextureButton
@export var red_key: TextureButton

@export var comment_bar: ColorRect
@onready var left_scene = "uid://brr0h8gm2cckt"
@onready var right_scene = "uid://cgf04uiltipup"

# Navigation.

func _on_left_arrow_pressed() -> void:
	get_tree().change_scene_to_file(left_scene)

func _on_right_arrow_pressed() -> void:
	get_tree().change_scene_to_file(right_scene)

# Load and save.

func _ready() -> void:
	# If the player already added the cord to the lamp, keep showing it.
	if GlobalStats.fixed_lamp:
		lamp_tug_button.show()
	# If the player already turned the lamp on, already have the cord pulled.
	if GlobalStats.lamp_on:
		lamp_tug_button.button_pressed = true
	# If the player already picked up the red key, don't show the red key.
	if "red_key" in GlobalStats.found_items:
		red_key.queue_free()

# Prop interactions.

func _on_lamp_shade_pressed() -> void:
	# Is the player using the lamp cord?
	if GlobalStats.selected_item_name == "lamp_tug":
		# If so, remove it from the inventory and show it by the lamp in-location.
		GlobalBus.delete_item.emit(GlobalStats.selected_item_name)
		GlobalStats.fixed_lamp = true
		lamp_tug_button.show()
	else:
		# If not, return whatever item the player is holding.
		GlobalBus.return_item.emit(GlobalStats.selected_item_name)

func _on_lamp_tug_toggled(toggled_on: bool) -> void:
	# Did the lamp just switched to be on?
	if toggled_on:
		# If so, play the animation of the lamp being turned on.
		if not GlobalStats.lamp_on:
			GlobalStats.lamp_on = true
			await create_tween().tween_property(lamp_tug_button, "position:y", lamp_tug_button.position.y + 20, 0.25).finished
		else:
			# If the lamp was already saved to be on, skip the animation.
			lamp_tug_button.position.y += 20
		# Show the transparent version of the lamp shade, and allow the player to click through it.
		lamp_shade.disabled = true
		lamp_shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		# If the lamp was switched off, update the global variable appropriately, play an animation, and make the lamp shade opaque again.
		GlobalStats.lamp_on = false
		await create_tween().tween_property(lamp_tug_button, "position:y", lamp_tug_button.position.y - 20, 0.25).finished
		lamp_shade.disabled = false
		lamp_shade.mouse_filter = Control.MOUSE_FILTER_STOP
