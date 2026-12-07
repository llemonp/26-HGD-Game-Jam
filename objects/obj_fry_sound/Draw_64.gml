// Set our own font and color, so other objects' settings don't change this text
draw_set_font(-1);
draw_set_colour(c_white);

// Center the text horizontally near the top of the screen
draw_set_halign(fa_center);
draw_text_transformed(display_get_gui_width() / 2, 8, "Press A and D to move", 1.5, 1.5, 0);

// Put text alignment back to normal so it doesn't affect other text
draw_set_halign(fa_left);

