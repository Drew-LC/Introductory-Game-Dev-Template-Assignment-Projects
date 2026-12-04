extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.hitbox.queue_free()
		var tween = get_tree().create_tween()
		tween.tween_property(body, "modulate", Color.RED, 0.2)
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()
