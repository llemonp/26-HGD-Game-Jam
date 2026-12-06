if (fries_collected >= fries_required) {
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
    // Add your completion behavior here
}

// Keep bucket inside room
var half_width = sprite_get_width(sprite_index) * abs(image_xscale) / 2;

x = clamp(x, half_width, room_width - half_width);