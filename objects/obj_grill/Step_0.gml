near = distance_to_object(obj_character) < 32;

if (near && keyboard_check_pressed(ord("E"))) {
    room_goto(rm_grill);
}
