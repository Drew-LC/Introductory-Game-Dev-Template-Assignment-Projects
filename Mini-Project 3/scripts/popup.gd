extends Control

@onready var menu = "uid://ceqdvefsl83vv"

# Upon booting up, make the pop-up scene invisible and be tiny.
func _ready() -> void:
	hide()
	scale = Vector2(0.0, 0.0)

# When the pop-up scene becomes visible, a signal is emitted to trigger this function.
func _on_visibility_changed() -> void:
	# When the pop-up is visible, play an animation of it becoming bigger rather than it just popping in.
	if visible:
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.5).set_trans(Tween.TRANS_CUBIC)

func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file(menu)
