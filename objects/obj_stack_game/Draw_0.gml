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

// Where the burger sits: middle of the screen, above the bar
var burger_x = room_width / 2;
var burger_y = room_height - 150;
var size = 3.5; // size of the burger

// Draw the bottom bun first, as the base
draw_sprite_ext(spr_bun_bottom, 0, burger_x, burger_y, size, size, 0, c_white, 1);

// Go through every ingredient that has landed, one by one
for (var i = 0; i < array_length(dropped); i++) {

    // Pick the right picture for this ingredient
    var spr = spr_patty;
    if (dropped[i] == "cheese") spr = spr_cheese;
    if (dropped[i] == "lettuce") spr = spr_lettuce;
    if (dropped[i] == "bun") spr = spr_bun_top;

     // Shift it sideways if it landed off-centre
    var stack_x = burger_x + offsets[i] * 3;

    // Each new layer sits 20 pixels higher than the one below it
    var stack_y = burger_y - (i + 1) * 50;

    // Draw this layer
    draw_sprite_ext(spr, 0, stack_x, stack_y, size, size, 0, c_white, 1);
}