if (near) {
  draw_sprite(spr_prompt_e, 0, x, y - 40);  
}

// Show the pop-up while the timer is running
if (popup_timer > 0) {

    // How big the pop-up is (1 = normal, 0.5 = half size)
    var size = 0.2;

    // Nudge the pop-up (negative x = left, negative y = up)
    var nudge_x = 70;
    var nudge_y = -20;

    // Middle of the grill trigger, at its top edge
    var pop_x = x + sprite_width / 2 + nudge_x;
    var pop_y = y + nudge_y;

    draw_sprite_ext(spr_popup_ingredients, 0, pop_x, pop_y, size, size, 0, c_white, 1);
}