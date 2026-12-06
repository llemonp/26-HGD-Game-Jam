is_transitioning = false;

if (room == rm_storage) x = 120;
if (room == rm_kitchen) x = room_width - sprite_get_width(sprite_index) - 50;
// visible = (room != rm_grill);