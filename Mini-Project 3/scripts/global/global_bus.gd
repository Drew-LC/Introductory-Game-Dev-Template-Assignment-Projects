extends Node

# Emit when an item is picked up from the location to the inventory.
signal new_item(item_name, item_icon)

# Emit when an item on the cursor should be put back to the inventory (misclick).
signal return_item(check_name)

# Emit when an item on the cursor should be deleted (correctly used on the right spot).
signal delete_item(check_name)

# Emit when an item on the cursor should be put back to the location.
signal placed_item(check_name, node)
