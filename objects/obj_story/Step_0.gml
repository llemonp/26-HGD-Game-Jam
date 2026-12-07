// Click or press E to show the next line
if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(ord("E"))) {

    // Move to the next line
    line_index += 1;

        // If there are no lines left, go to the next scene
    if (line_index >= array_length(lines)) {

        // Back to the start screen = restart the whole game fresh
        if (next_room == rm_start) game_restart();
        else room_goto(next_room);
    }
}
