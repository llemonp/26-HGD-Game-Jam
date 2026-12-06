if (fries_collected >= fries_required) {
	fries_pack_added = true;
	global.fries_count += 1;
	show_debug_message("Fries packs: " + string(global.fries_count));
    room_goto(global.return_room);
}

// Keyboard movement
var move = keyboard_check(vk_right) - keyboard_check(vk_left);

// Also support A and D
move = keyboard_check(ord("D")) - keyboard_check(ord("A"))
     + keyboard_check(vk_right) - keyboard_check(vk_left);

// Move bucket
x += move * move_speed;

if (fries_collected >= fries_required) {
    // Player has collected enough fries
    // Save the total fries collected
}

// Keep bucket inside room
var half_width = sprite_get_width(sprite_index) * abs(image_xscale) / 2;

x = clamp(x, half_width, room_width - half_width);