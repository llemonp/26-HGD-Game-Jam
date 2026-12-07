near = distance_to_object(obj_character) < 32;

// Press E at the grill to start cooking
if (near && keyboard_check_pressed(ord("E"))) {

    // Grab the player's inventory list
    var inv = obj_character.inventory;

    // Check that every burger ingredient is in the list
    if (array_contains(inv, "bun") && array_contains(inv, "patty") && array_contains(inv, "cheese") && array_contains(inv, "lettuce")) {

        // Use up the ingredients by emptying the inventory
        obj_character.inventory = [];

        // Go cook
        room_goto(rm_grill);
    }
    else {
        popup_timer = 120;   // show the pop-up for 120 frames (about 2 seconds)
		
    }
}
// Count the pop-up timer down to 0
if (popup_timer > 0) popup_timer -= 1;