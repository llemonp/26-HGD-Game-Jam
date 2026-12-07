near = distance_to_object(obj_character) < 32;

if (near && keyboard_check_pressed(ord("E"))) {

    // Grab the player's inventory list
    var inv = obj_character.inventory;

    // Check that the player has fries
    if (array_contains(inv, "fries")) {

        // Save the current room before leaving
        global.return_room = room;

        // Use up the ingredients
        obj_character.inventory = [];

        // Go cook
        room_goto(rm_fry_game);
    }
    else {
        show_debug_message("You need some potatoes to make fries!");
    }
}