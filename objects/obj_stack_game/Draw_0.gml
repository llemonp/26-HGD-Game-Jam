// Bar position and size on screen
var bar_w = 600;                          // how wide the bar is
var bar_h = 40;                           // how tall the bar is
var bar_x = (room_width - bar_w) / 2;     // centres the bar left to right
var bar_y = room_height - bar_h - 40;     // sits near the bottom with 40 pixels of padding

// Draw the grey background bar
draw_set_colour(c_gray);
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

// Draw the green target zone, sized by the current zone value
draw_set_colour(c_lime);
var zl = bar_x + bar_w * ((50 - zone) / 100);   // left edge of the zone
var zr = bar_x + bar_w * ((50 + zone) / 100);   // right edge of the zone
draw_rectangle(zl, bar_y, zr, bar_y + bar_h, false);

// Draw the white marker, placed by its 0 to 100 position
// It pokes out 5 pixels above and below the bar
draw_set_colour(c_white);
var mx = bar_x + bar_w * (marker / 100);
draw_rectangle(mx - 4, bar_y - 5, mx + 4, bar_y + bar_h + 5, false);