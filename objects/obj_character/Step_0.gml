
/// @description Player movement
<<<<<<< HEAD

// Stop movement during transitions
=======
if (room == rm_grill) exit;
>>>>>>> c23e70ee5bad68ed68e107d3b51c576246873d6a
if (is_transitioning) {
    exit;
}

// Keyboard input
moveRight = keyboard_check(ord("D")) || keyboard_check(vk_right);
moveLeft  = keyboard_check(ord("A")) || keyboard_check(vk_left);

// Calculate movement
vx = (moveRight - moveLeft) * walkSpeed;
x += vx;

// Scaled sprite width
var half_width = (sprite_get_width(sprite_index) * abs(image_xscale)) / 2;

// Transition positions
var kitchen_exit = room_width - half_width - 50;
var storage_exit = half_width - 30;

// KITCHEN: Move RIGHT -> STORAGE
if (room == rm_kitchen && moveRight && x >= kitchen_exit) {
    is_transitioning = true;

    if (instance_exists(obj_fade)) {
        with (obj_fade) {
            target_room = rm_storage;
            fade_state = 1;
        }
    } else {
        room_goto(rm_storage);
    }

    exit;
}

// STORAGE: Move LEFT -> KITCHEN
if (room == rm_storage && moveLeft && x <= storage_exit) {
    is_transitioning = true;

    if (instance_exists(obj_fade)) {
        with (obj_fade) {
            target_room = rm_kitchen;
            fade_state = 1;
        }
    } else {
        room_goto(rm_kitchen);
    }

    exit;
}

// Room boundaries
if (room == rm_storage) {
    x = clamp(x, storage_exit - 200, room_width - half_width - 200);
}
else {
    x = clamp(x, half_width - 300, kitchen_exit);
}
