var grow = hover ? 1.1 : 1;   // slightly bigger when the mouse is over it
draw_sprite_ext(sprite_index, 0, x, y, base_xscale * grow, base_yscale * grow, 0, c_white, 1);