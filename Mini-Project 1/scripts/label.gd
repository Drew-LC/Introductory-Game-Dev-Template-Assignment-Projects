extends Label

var score := 0

func _ready() -> void:
	text = "Score: " + str(score)

func _on_character_body_2d_increase_score() -> void:
	score += 1
	text = "Score: " + str(score)
