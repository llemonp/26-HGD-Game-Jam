// Keyboard movement
var move = keyboard_check(vk_right) - keyboard_check(vk_left);

// Also support A and D
move = keyboard_check(ord("D")) - keyboard_check(ord("A"))
     + keyboard_check(vk_right) - keyboard_check(vk_left);

// Move bucket
x += move * move_speed;

// Keep bucket inside room
var half_width = sprite_get_width(sprite_index) * abs(image_xscale) / 2;

x = clamp(x, half_width, room_width - half_width);