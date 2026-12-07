// Click or press E to show the next line
if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(ord("E"))) {

    // Move to the next line
    line_index += 1;

    // If there are no lines left, go to the next scene
    if (line_index >= array_length(lines)) {
        room_goto(next_room);
    }
}