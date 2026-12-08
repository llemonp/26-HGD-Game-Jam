// Once the tutorial is over, show the scary pop-up while the timer runs, then nothing
if (global.tutorial_done) {
	if (room == rm_kitchen && survive_timer > 0) {

        // Shake: move the text a few random pixels each frame
        var shake_x = irandom_range(-4, 4);
        var shake_y = irandom_range(-4, 4);

        var mid_x = display_get_gui_width() / 2 + shake_x;
        var mid_y = display_get_gui_height() / 2 + shake_y;
        var text_size = 4;

        draw_set_alpha(1);
        draw_set_font(-1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        // Black shadow so it stands out on any background
        draw_set_colour(c_black);
        draw_text_transformed(mid_x + 4, mid_y + 4, "Now, SURVIVE THE SHIFT!", text_size, text_size, 0);

        // Blood red text on top
        draw_set_colour(c_red);
        draw_text_transformed(mid_x, mid_y, "Now, SURVIVE THE SHIFT!", text_size, text_size, 0);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
    exit;
}

// Only show the tutorial in the kitchen, storage, and window
if (room != rm_kitchen && room != rm_storage && room != rm_window) exit;

// Screen size
var screen_w = display_get_gui_width();
var screen_h = display_get_gui_height();
var mid_x = screen_w / 2;

// How big each one is drawn (1 = normal, 0.5 = half size)
var header_size = 0.55;
var skip_size = 0.4;

// Draw the TUTORIAL header at the top center
var header_w = sprite_get_width(spr_tutorial_header) * header_size;
draw_sprite_ext(spr_tutorial_header, 0, mid_x - header_w / 2, 20, header_size, header_size, 0, c_white, 1);

// Draw the skip prompt in the bottom-left corner, 20 pixels from the edges
var skip_h = sprite_get_height(spr_tutorial_skip) * skip_size;
draw_sprite_ext(spr_tutorial_skip, 0, 20, screen_h - skip_h - 20, skip_size, skip_size, 0, c_white, 1);

// Pick the instruction for the current step
var msg = "";
if (global.tutorial_step == 0) msg = "Use A and D to go left and right, and press E at the counter to check window. A zombie is here!";

// Step 1: one message while still in the window, another once they leave it
if (global.tutorial_step == 1) {
    if (room == rm_window) msg = "Order received, top right. Press Q to exit!";
    else msg = "Go right to the storage room.";
}

if (global.tutorial_step == 2) msg = "Press E on the boxes to grab a patty, bun, lettuce, and cheese.";
if (global.tutorial_step == 3) msg = "Go back to the kitchen and press E at the grill to cook!";
if (global.tutorial_step == 4) msg = "Now go back to storage and grab a potato.";
if (global.tutorial_step == 5) msg = "Press E at the fryer to make fries!";
if (global.tutorial_step == 6) msg = "Return to the window to serve the customer!";
if (global.tutorial_step == 7) msg = "Press E to submit the order!";

// Text settings
var text_size = 1.5;
// How far up from the bottom of the screen the text sits (bigger = higher)
var from_bottom = 150;
var text_y = screen_h - from_bottom;
var pad = 8;   // space between the text and its background box
draw_set_font(-1);

// How big the text is, so the background fits around it
var w = string_width(msg) * text_size;
var h = string_height(msg) * text_size;

// See-through black box behind the text
draw_set_colour(c_black);
draw_set_alpha(0.6);
draw_rectangle(mid_x - w / 2 - pad, text_y - pad, mid_x + w / 2 + pad, text_y + h + pad, false);
draw_set_alpha(1);

// The instruction text, centered
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_text_transformed(mid_x, text_y, msg, text_size, text_size, 0);
draw_set_halign(fa_left);   // back to normal for other text