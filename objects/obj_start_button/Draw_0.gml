// Bob the button up and down over time
var bounce = sin(current_time / 300) * 6;   // 300 = speed, 6 = how far it moves

// Draw the button at its spot, shifted by the bounce, keeping the size you set in the room
draw_sprite_ext(sprite_index, 0, x, y + bounce, image_xscale, image_yscale, 0, c_white, 1);