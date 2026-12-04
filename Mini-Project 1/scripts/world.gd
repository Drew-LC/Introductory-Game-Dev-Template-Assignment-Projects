extends Node2D

const COIN = preload("uid://cwh808yn8tn72")
const ENEMY = preload("uid://k8f5jh8e73i0")

func _on_coin_timer_timeout() -> void:
	var new_coin = COIN.instantiate()
	add_child(new_coin)

func _on_enemy_timer_timeout() -> void:
	var new_enemy = ENEMY.instantiate()
	add_child(new_enemy)

#func _ready():
	#$Player.increase_score.connect($Label._on_character_body_2d_increase_score)

func _on_exit_button_pressed() -> void:
	# This goes back to this compilation's main screen.
	get_tree().change_scene_to_file("uid://bfdiu6jhkrary")
