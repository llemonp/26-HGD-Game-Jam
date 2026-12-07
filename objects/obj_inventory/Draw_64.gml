// Don't show the inventory during the minigames or the window view
if (room == rm_grill || room == rm_fry_game || room == rm_window) exit;

// Get the player's inventory list (stop if the player doesn't exist)
if (!instance_exists(obj_character)) exit;
var inv = obj_character.inventory;

// Where the inventory bar goes, and how big it's drawn
var bar_size = 3;    // 2 = twice as big as your drawing
var bar_x = display_get_gui_width() - sprite_get_width(spr_slot) * bar_size - 20;
// Bottom of the screen, minus the bar's height, minus 20 pixels of padding
var bar_y = display_get_gui_height() - sprite_get_height(spr_slot) * bar_size - -20;

// Draw the whole inventory bar (all 4 slots)
draw_sprite_ext(spr_slot, 0, bar_x, bar_y, bar_size, bar_size, 0, c_white, 1);

// Thickness of the dark outer border of your bar drawing (tune this)
var border = 42;

// Work out how wide one slot is (the inside of the bar split into 4)
var bar_w = sprite_get_width(spr_slot) * bar_size;
var bar_h = sprite_get_height(spr_slot) * bar_size;
var slot_w = (bar_w - border * 2) / 4;

// Draw each item the player is holding in its own slot
for (var i = 0; i < array_length(inv) && i < 4; i++) {

    // Pick the right picture for the item
    var spr = spr_patty;
    if (inv[i] == "bun") spr = spr_bun_top;
    if (inv[i] == "cheese") spr = spr_cheese;
    if (inv[i] == "lettuce") spr = spr_lettuce;
    if (inv[i] == "fries") spr = single_fry;

    // Shrink the picture to fit (bigger padding number = smaller icons)
    var padding = 20;
    var scale = min((slot_w - padding) / sprite_get_width(spr), (bar_h - padding) / sprite_get_height(spr));

    // Middle of this slot, measured from inside the border
    var item_x = bar_x + border + slot_w * i + slot_w / 2;

    // How high the icon sits (bigger lift number = icon sits higher)
    var lift = 95;
    var item_y = bar_y + bar_h - lift;

    // Draw the item
    draw_sprite_ext(spr, 0, item_x, item_y, scale, scale, 0, c_white, 1);
}