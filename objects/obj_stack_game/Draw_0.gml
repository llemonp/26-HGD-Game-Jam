// Bar position and size on screen
var bar_x = 200;      // left edge of the bar
var bar_y = 500;      // how far down the screen it sits
var bar_w = 400;      // how wide the bar is

// Draw the grey background bar
draw_set_colour(c_gray);
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + 20, false);

// Draw the green target zone, sized by the current zone value
draw_set_colour(c_lime);
var zl = bar_x + bar_w * ((50 - zone) / 100);   // left edge of the zone
var zr = bar_x + bar_w * ((50 + zone) / 100);   // right edge of the zone
draw_rectangle(zl, bar_y, zr, bar_y + 20, false);

// Draw the white marker, placed by its 0 to 100 position
draw_set_colour(c_white);
var mx = bar_x + bar_w * (marker / 100);
draw_rectangle(mx - 3, bar_y - 5, mx + 3, bar_y + 25, false);