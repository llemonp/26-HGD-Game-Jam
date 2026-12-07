// Check if the player is close to this box
near = distance_to_object(obj_character) < 32;

// Press E at a box to pick up its ingredient
if (near && keyboard_check_pressed(ord("E"))) {

    // Grab the player's inventory list
    var inv = obj_character.inventory;

    // Only pick it up if there's an empty slot and you don't have it already
    if (array_length(inv) < 4 && !array_contains(inv, ingredient)) {
        array_push(inv, ingredient);
		audio_play_sound(snd_box, 1, false);   // box opening sound once
    }
}