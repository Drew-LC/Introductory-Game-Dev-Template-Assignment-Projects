extends Node

# Audio volume
var bgm_volume = 0.75
var sfx_volume = 0.75

# What item is the player holding?
var selected_item_name := ""

# What is in the player's inventory?
var inventory_list := {}

# What items did the player already get?
var found_items := {}

# Right view variables to remember
# Default flower colors from left to right
var current_flowers := ["purple_flower", "orange_flower", "blue_flower", "green_flower"]
# Did player already unlock window?
var unlocked_window := false
# Did player already put down the flowers in correct order?
var all_flowers_right := false

# Left view variables to remember
# Did player already put the lamp cord to the lamp?
var fixed_lamp := false
# Did player already pull the lamp cord to turn on the lamp?
var lamp_on := false

# Left view variables to remember
# Did player already flip the left portrait?
var flipped_left_portrait := false
# Did player already click on the right portrait?
var moved_right_portrait := false
# Did player already unlock safe with red key?
var unlocked_safe := false

# Reset all above global variables to their default sefined states.
func set_default():
	selected_item_name = ""
	inventory_list = {}
	found_items = {}
	current_flowers = ["purple_flower", "orange_flower", "blue_flower", "green_flower"]
	unlocked_window = false
	all_flowers_right = false
	fixed_lamp = false
	lamp_on = false
	flipped_left_portrait = false
	moved_right_portrait = false
	unlocked_safe = false
