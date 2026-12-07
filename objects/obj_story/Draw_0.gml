// How big the text is (1 = normal, 2 = twice as big)
var text_size = 1.5;

// How tall the dark box is (smaller = less of your art covered)
var box_h = 50;

// The top edge of the box
var box_top = room_height - box_h;

// Dark see-through box along the bottom
draw_set_colour(c_black);
draw_set_alpha(0.4);   // lower = more see-through
draw_rectangle(0, box_top, room_width, room_height, false);
draw_set_alpha(1);     // back to solid for the text

// The current story line, near the top of the box
draw_set_colour(c_white);
if (line_index < array_length(lines)) {
    draw_text_transformed(30, box_top + 10, lines[line_index], text_size, text_size, 0);
}

// Line the text up from its right side, 20 pixels in from the screen's right edge
draw_set_halign(fa_right);
draw_text(room_width - 20, room_height - 25, "Click to continue");
draw_set_halign(fa_left);   // back to normal for other text