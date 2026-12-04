extends Area2D

signal increase_score

var speed := 20

func _process(_delta: float) -> void:
	if Input.is_action_pressed("left"):
		position.x -= speed
	if Input.is_action_pressed("right"):
		position.x += speed
	if Input.is_action_pressed("up"):
		position.y -= speed
	if Input.is_action_pressed("down"):
		position.y += speed

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		area.queue_free()
		increase_score.emit()
	elif area.is_in_group("enemy"):
		get_tree().reload_current_scene.call_deferred()
