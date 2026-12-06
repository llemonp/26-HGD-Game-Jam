// Check if the player is close to the counter
near = distance_to_object(obj_character) < 32;

// Press E at the counter to look out the window
if (near && keyboard_check_pressed(ord("E"))) {
    room_goto(rm_window);
}