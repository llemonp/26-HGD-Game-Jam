// Press R to drop the last item you picked up
if (keyboard_check_pressed(ord("R")) && instance_exists(obj_character)) {

    var inv = obj_character.inventory;

    // Only drop something if the inventory isn't empty
    if (array_length(inv) > 0) {
        array_pop(inv);   // removes the last item in the list
    }
}