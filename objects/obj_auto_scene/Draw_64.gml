// Only draw if this scene has a message
if (message != "") {
	
	draw_set_alpha(1);   // fully solid text, no matter what other objects set

    var text_size = 4;                              // how big the text is
    var mid_x = display_get_gui_width() / 2;        // center of the screen
    var mid_y = 80

    draw_set_font(-1);
    draw_set_colour(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // Black copy slightly offset, as a shadow so it's readable on any art
    draw_set_colour(c_black);
    draw_text_transformed(mid_x + 4, mid_y + 4, message, text_size, text_size, 0);

    // White text on top
    draw_set_colour(c_white);
    draw_text_transformed(mid_x, mid_y, message, text_size, text_size, 0);

    // Back to normal for other text
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}