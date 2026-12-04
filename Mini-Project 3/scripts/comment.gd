extends ColorRect

@onready var label: Label = $Label

# Upon booting up, make the comment bar just above the screen to be out of sight.
func _ready() -> void:
	# This just means to move at the top of the screen the same number of distance as its y-size.
	position.y = -1 * custom_minimum_size.y
	show()

# When this function is called, play the animation of the comment and its text coming in.
func play_comment(text : String):
	show_comment(text)
	await get_tree().create_timer(3.0).timeout
	hide_comment()

# Move the comment bar down and make the text be typed letter-by-letter.
func show_comment(text : String):
	var tween = create_tween()
	tween.parallel().tween_property(self, "position:y", 0.0, 0.2)
	tween.parallel().tween_property(label, "text", text, 0.5)

# Move the comment bar up out of sight and reset the text.
func hide_comment():
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(0.0, -1 * custom_minimum_size.y), 0.2)
	label.text = ""

# Whenever the player clicks ANYWHERE, hide the comment bar.
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		hide_comment()
