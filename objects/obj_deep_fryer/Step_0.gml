near = distance_to_object(obj_character) < 32;

if (near && keyboard_check_pressed(ord("E"))) {

    // Grab the player's inventory list
    var inv = obj_character.inventory;

    // Check that the player has fries
    if (array_contains(inv, "fries")) {

        // Save the current room before leaving
        global.return_room = room;

        // Use up just one potato (find it in the list and remove only that one)
        array_delete(inv, array_get_index(inv, "fries"), 1);

        // Go cook
        room_goto(rm_fry_game);
    }
    else {
        popup_timer = 120;   // show the "get all the ingredients" pop-up for about 2 seconds
    }
}

// Count the pop-up timer down to 0
if (popup_timer > 0) popup_timer -= 1;