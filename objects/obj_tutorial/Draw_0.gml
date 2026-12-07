// No arrow once the tutorial is finished or skipped
if (global.tutorial_done) exit;

// Where the arrow's tip goes, and which way it points
var tip_x = -1;      // -1 means "no arrow right now"
var tip_y = -1;
var angle = 0;       // 0 = points down, 90 = right, 270 = left

// Step 0: point down at the counter
if (global.tutorial_step == 0 && room == rm_kitchen) {
    tip_x = obj_counter.x + obj_counter.sprite_width / 2;
    tip_y = obj_counter.y;
}

// Step 1: point right at the storage doorway
if (global.tutorial_step == 1 && room == rm_kitchen) {
    tip_x = room_width - 120;
    tip_y = room_height / 2;
    angle = 90;
}

// Step 2: point down at a box
if (global.tutorial_step == 2 && room == rm_storage) {
    tip_x = obj_box.x + obj_box.sprite_width / 2;
    tip_y = obj_box.y;
}

// Step 3 in storage: point left at the doorway back to the kitchen
if (global.tutorial_step == 3 && room == rm_storage) {
    tip_x = 60;
    tip_y = room_height / 2;
    angle = 270;
}

// Step 3 in the kitchen: point down at the grill
if (global.tutorial_step == 3 && room == rm_kitchen) {
    tip_x = obj_grill.x + obj_grill.sprite_width / 2;
    tip_y = obj_grill.y;
	tip_x = obj_grill.x + obj_grill.sprite_width / 2 - 30;
    tip_y = obj_grill.y - 20;
}

// Step 4 in the kitchen: point right at the storage doorway
if (global.tutorial_step == 4 && room == rm_kitchen) {
    tip_x = room_width - 60;
    tip_y = room_height / 2;
    angle = 90;
}

// Step 4 in storage: point down at the potato box
if (global.tutorial_step == 4 && room == rm_storage) {
    with (obj_box) {
        if (ingredient == "fries") {
            tip_x = x + sprite_width / 2;
            tip_y = y;
        }
    }
}

// Step 5 in storage: point left at the doorway back to the kitchen
if (global.tutorial_step == 5 && room == rm_storage) {
    tip_x = 60;
    tip_y = room_height / 2;
    angle = 270;
}

// Step 5 in the kitchen: point down at the fryer
if (global.tutorial_step == 5 && room == rm_kitchen) {
    tip_x = obj_deep_fryer.x + obj_deep_fryer.sprite_width / 2;
    tip_y = obj_deep_fryer.y;
}

// Step 6: point toward the window
// Step 6: point toward the window
if (global.tutorial_step == 6 && room == rm_kitchen) {
    tip_x = 876;
    tip_y = 200;
    angle = 0;
}

// Step 7: point down at the window interaction point
if (global.tutorial_step == 7 && room == rm_window) {
    tip_x = obj_window.x + obj_window.sprite_width / 2;
    tip_y = obj_window.y;
}

// If this step has no arrow, stop here
if (tip_x == -1) exit;

// Bounce along the direction the arrow points
var bounce = sin(current_time / 200) * 10;
var bounce_x = lengthdir_x(bounce, angle - 90);
var bounce_y = lengthdir_y(bounce, angle - 90);

// Draw the arrow
var size = 0.36;   // same size as your placed arrow
draw_sprite_ext(spr_arrow, 0, tip_x + bounce_x, tip_y + bounce_y, size, size, angle, c_white, 1);