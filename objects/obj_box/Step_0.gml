near = distance_to_object(obj_character) < 32;

if (near && keyboard_check_pressed(ord("E"))) {
    var inv = obj_character.inventory;
    var has_it = array_contains(inv, ingredient);

    if (ingredient == "fries") {
        if (array_length(inv) == 0) array_push(inv, "fries");
    }
    else if (!has_it && !array_contains(inv, "fries")) {
        array_push(inv, ingredient);
    }
    show_debug_message(inv);
}
