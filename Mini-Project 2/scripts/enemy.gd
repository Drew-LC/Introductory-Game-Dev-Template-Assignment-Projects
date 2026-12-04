extends CharacterBody2D

var speed := 200.0
var jump_velocity := -600.0
var gravity := 980.0
var direction := -1

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: CollisionShape2D = $CollisionShape2D
@onready var ray_cast_2d_left: RayCast2D = $RayCast2DLeft
@onready var ray_cast_2d_right: RayCast2D = $RayCast2DRight

func _physics_process(delta: float) -> void:
	if direction:
		velocity.x = direction * speed
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if ray_cast_2d_left.is_colliding():
		direction = 1
	if ray_cast_2d_right.is_colliding():
		direction = -1
	
	move_and_slide()
	
	#if direction:
		#velocity.x = direction * speed
		#if direction > 0:
			#sprite.flip_h = true
		#elif direction < 0:
			#sprite.flip_h = false
	#
	#if not is_on_floor():
		#velocity.y += gravity * delta
		#sprite.play("dead")
	#else:
		#sprite.play("default")
	#
	#if ray_cast_2d_left.is_colliding():
		#direction = 1
	#if ray_cast_2d_right.is_colliding():
		#direction = -1
	#
	#move_and_slide()
