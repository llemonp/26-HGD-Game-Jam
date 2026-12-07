// Check if enough fries have been collected
if (fries_collected >= fries_required && !fries_pack_added) {
    fries_pack_added = true;
    global.fries_count += 1;

    show_debug_message("Fries packs: " + string(global.fries_count));
}

// Detect when bucket reaches fries_1
if (sprite_index == fries_1 && !fully_cooked) {
    fully_cooked = true;

    // Start 1.5-second countdown immediately
    alarm[0] = 90;

    // Start ending animation
    sprite_index = fries_4;
    image_index = 0;
    image_speed = 0.3;
}

// Stop bucket movement during transition
if (fully_cooked) {
    exit;
}

// Normal bucket movement
var move = keyboard_check(ord("D")) - keyboard_check(ord("A"))
         + keyboard_check(vk_right) - keyboard_check(vk_left);

x += move * move_speed;

// Keep bucket inside room
var half_width = sprite_get_width(sprite_index) * abs(image_xscale) / 2;
x = clamp(x, half_width, room_width - half_width);