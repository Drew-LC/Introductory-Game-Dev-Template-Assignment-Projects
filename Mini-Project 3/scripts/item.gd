extends TextureButton

# The main properties of an item.
@export var item_name : String
@export var item_icon : Texture

# Is the item in a location, the inventory, or on the player's cursor?
enum STATE {LOCATION = 0, INVENTORY = 1, CURSOR = 2}
@export var item_type : STATE

# Miscellaneous properties.
@onready var item = preload("uid://c8nxbwodl6anx")
@onready var panel_position

# Runs upon booting the game up.
func _ready() -> void:
	texture_normal = item_icon
	## Connect three global signals to remove_item, reput_item, and place_item such
	## that any scene in the game can emit such signals to run the respective functions
	## in the right item.
	GlobalBus.delete_item.connect(remove_item)
	GlobalBus.return_item.connect(reput_item)
	GlobalBus.placed_item.connect(place_item)

# If the item is in its cursor state, follow the player's cursor.
func _process(_delta: float) -> void:
	if item_type == STATE.CURSOR:
		position = get_global_mouse_position() - panel_position

# Run the following logic depending on the clicked item's current state.
func _on_pressed() -> void:
	# If the item within a location is clicked on, remove it and add the inventory version to the inventory.
	if item_type == STATE.LOCATION:
		### Emit the global signal that tells the inventory to add the inventory version of this item.
		GlobalBus.new_item.emit(item_name, item_icon)
		queue_free()
	# If the item within the inventory is clicked on, set it to follow the player's cursor.
	if item_type == STATE.INVENTORY:
		### If the player is already selecting an item while selecting a new item in their inventory,
		### emit the global signal that runs return_item using the already selected item in order to
		### put that item back into the inventory, allowing for the next selected item to join the cursor.
		GlobalBus.return_item.emit(GlobalStats.selected_item_name)
		### Update the global variable containing the player's selected item on their cursor.
		GlobalStats.selected_item_name = item_name
		panel_position = global_position
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		item_type = STATE.CURSOR

# If the player clicks anywhere on the screen that doesn't already handle the player's clicks,
# put the player's selected item (if any) back to their inventory.
func _unhandled_input(event: InputEvent) -> void:
	if item_type == STATE.CURSOR and event.is_action_pressed("left_click"):
		reput_item(item_name)

# Delete the selected item when correctly used on the right spot.
func remove_item(check_name):
	if item_name == check_name:
		### Update the global variable listing the player's current inventory to no longer list the removed item.
		GlobalStats.inventory_list.erase(check_name)
		### Reset the global variable containing the player's selected item on their cursor.
		GlobalStats.selected_item_name = ""
		queue_free()

# Put the selected item back from the cursor to the inventory.
func reput_item(check_name):
	if item_name == check_name:
		### Reset the global variable containing the player's selected item on their cursor.
		GlobalStats.selected_item_name = ""
		mouse_filter = Control.MOUSE_FILTER_STOP
		item_type = STATE.INVENTORY
		global_position = panel_position

# Put the selected item onto the location itself, creating a new copy of it and specifying it is
# a location version.
func place_item(check_name, location_node):
	if item_name == check_name:
		### Update the global variable listing the player's current inventory to no longer list the removed item.
		GlobalStats.inventory_list.erase(check_name)
		### Reset the global variable containing the player's selected item on their cursor.
		GlobalStats.selected_item_name = ""
		var new_item = item.instantiate()
		new_item.item_name = item_name
		new_item.item_icon = item_icon
		new_item.item_type = 0
		location_node.add_child(new_item)
		queue_free()
