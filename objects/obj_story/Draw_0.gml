// How big the text is (1 = normal, 2 = twice as big)
var text_size = 2;

// Dark box along the bottom of the screen for the text to sit on
draw_set_colour(c_black);
draw_set_alpha(0.7);   // 0.7 = slightly see-through
draw_rectangle(0, room_height - 160, room_width, room_height, false);
draw_set_alpha(1);     // back to fully solid for everything else

// The story text, in white
draw_set_colour(c_white);
// Show the current line (only if there is one, so it doesn't crash after the last line)
if (line_index < array_length(lines)) {
    draw_text_transformed(40, room_height - 140, lines[line_index], text_size, text_size, 0);
}

// Reminder in the bottom-right corner
draw_text_transformed(room_width - 400, room_height - 50, "Press E to continue", text_size, text_size, 0);