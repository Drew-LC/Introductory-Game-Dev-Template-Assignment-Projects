extends HBoxContainer

var item = preload("uid://c8nxbwodl6anx")

func _ready() -> void:
	# Connect a global signal to the add_item function such that when it emits with the
	# item to be added from anywhere within the game, the add_item function runs taking in
	# this item.
	GlobalBus.new_item.connect(add_item)
	# For every item saved in the global inventory list, add them to the local inventory bar.
	for saved_item in GlobalStats.inventory_list:
		add_item(saved_item, GlobalStats.inventory_list[saved_item])

# Add a given item to the inventory.
func add_item(item_name, item_icon):
	# Find a panel in the inventory to put in the next item.
	for panel in self.get_children():
		# The found panel must not already have an item.
		if panel.get_child_count() == 0:
			# Set up a copy of this item with the same name and icon as the clicked itme.
			var new_item = item.instantiate()
			new_item.item_name = item_name
			new_item.item_icon = item_icon
			# Descale this copy to fit within the panel.
			new_item.custom_maximum_size = Vector2(70.0, 70.0)
			panel.add_child(new_item)
			# Update the global variable lists to include the newly added item.
			GlobalStats.inventory_list[item_name] = item_icon
			GlobalStats.found_items[item_name] = item_icon
			break
