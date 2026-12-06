is_transitioning = false;

if (room == rm_storage) x = 120;
if (room == rm_kitchen) x = room_width - sprite_get_width(sprite_index) - 50;
if (room == rm_grill || room == rm_fry_game || room == rm_window) {
    visible = false;
}
else {
    visible = true;
}