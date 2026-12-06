
/// @description Player movement
// Don't run movement while in the first-person grill room
if (room == rm_grill || room == rm_fry_game || room == rm_window) exit;

// Stop movement during transitions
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
var kitchen_exit = room_width - half_width;
var storage_exit = -45;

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

// Determine facing direction
if (vx < 0) {
    facing = "left";
}
else if (vx > 0) {
    facing = "right";
}

// Check if player is walking
is_walking = (vx != 0);

// Update walking animation
if (is_walking) {
    walk_timer++;

    if (walk_timer >= animation_speed) {
        walk_timer = 0;
        walk_frame = 1 - walk_frame;
    }
}
else {
    walk_timer = 0;
    walk_frame = 0;
}

// Select walking sprite
switch (facing) {
    case "left":
        sprite_index = (is_walking && walk_frame == 1)
            ? facing_left_walk
            : facing_left;
        break;

    case "right":
        sprite_index = (is_walking && walk_frame == 1)
            ? facing_right_walk
            : face_right;
        break;
}
