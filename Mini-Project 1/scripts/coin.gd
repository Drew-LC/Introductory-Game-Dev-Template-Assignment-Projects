extends Area2D

var speed := 5

func _ready() -> void:
	position.x = randf_range(0, get_viewport().size.x)

func _process(_delta: float) -> void:
	position.y += speed
	
	if position.y > get_viewport().size.y:
		queue_free()
