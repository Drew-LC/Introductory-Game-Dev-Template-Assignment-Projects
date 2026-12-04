extends CharacterBody2D

var speed := 300.0
var jump_velocity := -500.0
var gravity := 9.8

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: CollisionShape2D = $CollisionShape2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	
	if direction:
		velocity.x = direction * speed
		sprite.play("move")
		if direction < 0:
			sprite.flip_h = true
		elif direction > 0:
			sprite.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		sprite.play("default")
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	
	if not is_on_floor():
		velocity.y += gravity
		sprite.play("jump")
	
	move_and_slide()
