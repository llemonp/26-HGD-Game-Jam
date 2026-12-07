// If the player clicks on the button, start the story
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    room_goto(rm_forest);
}