// How far from the right edge (bigger = further toward the middle)
var from_right = 1200;

// How far down from the top (bigger = lower)
var from_top = 40;

// Set our own font and color, so other objects' settings don't change this text
draw_set_font(-1);           // -1 = GameMaker's default font (use fnt_ui here if you made one)
draw_set_colour(c_white);    // white text

// Draw the reminder 1.5 times bigger
draw_text_transformed(room_width - from_right, from_top, "Press Q to go back", 1.5, 1.5, 0);
// Remind the player how to submit food
draw_set_color(c_yellow);
draw_text_transformed(room_width - from_right + 500, from_top, "Press E to sell the food", 1.5, 1.5, 0);
