// Once the tutorial is over, count down the pop-up timer, but only in the kitchen
if (global.tutorial_done) {
    if (room == rm_kitchen && survive_timer > 0) survive_timer -= 1;
    exit;
}

// Press T to skip the whole tutorial
if (keyboard_check_pressed(ord("T"))) {
    global.tutorial_done = true;
    survive_timer = 150;   // show the pop-up for about 2.5 seconds
}

// Clicking the skip picture also skips the tutorial
// (these numbers must match where the Draw GUI event draws it)
var skip_size = 0.4;
var skip_w = sprite_get_width(spr_tutorial_skip) * skip_size;
var skip_h = sprite_get_height(spr_tutorial_skip) * skip_size;
var skip_x = 20;
var skip_y = display_get_gui_height() - skip_h - 20;

// Where the mouse is on the screen
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// If they click inside the skip picture, skip the tutorial
if (mouse_check_button_pressed(mb_left) && mx >= skip_x && mx <= skip_x + skip_w && my >= skip_y && my <= skip_y + skip_h) {
    global.tutorial_done = true;
    survive_timer = 150;   // show the pop-up for about 2.5 seconds
}

// Step 0 -> 1: the player opened the window
if (global.tutorial_step == 0 && room == rm_window) {
    global.tutorial_step = 1;
}

// Step 1 -> 2: the player walked into the storage room
if (global.tutorial_step == 1 && room == rm_storage) {
    global.tutorial_step = 2;
}

// Step 2 -> 3: the player is holding all four burger ingredients
if (global.tutorial_step == 2 && instance_exists(obj_character)) {
    var inv = obj_character.inventory;
    if (array_contains(inv, "bun") && array_contains(inv, "patty") && array_contains(inv, "cheese") && array_contains(inv, "lettuce")) {
        global.tutorial_step = 3;
    }
}

// Step 3 -> 4: the player opened the grill
if (global.tutorial_step == 3 && room == rm_grill) {
    global.tutorial_step = 4;
}

// Step 4 -> 5: the player is holding a potato
if (global.tutorial_step == 4 && instance_exists(obj_character)) {
    if (array_contains(obj_character.inventory, "fries")) {
        global.tutorial_step = 5;
    }
}

// Step 5 -> 6: the player opened the fry game
if (global.tutorial_step == 5 && room == rm_fry_game) {
    global.tutorial_step = 6;
}

// Step 6 -> 7: the player returns to the window
if (global.tutorial_step == 6 && room == rm_window) {
    global.tutorial_step = 7;
}

// Step 7 -> done: the order was served, so the tutorial is finished
if (global.tutorial_step == 7 && instance_exists(obj_customer_manager)) {
    if (obj_customer_manager.complete_order || !obj_customer_manager.customer_active) {
        global.tutorial_done = true;
        survive_timer = 150;   // show the pop-up for about 2.5 seconds
    }
}