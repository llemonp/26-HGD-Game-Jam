// Show the E prompt above the fryer when the player is close
if (near) {
    draw_sprite(spr_prompt_e, 0, x, y - 40);
}

// Show the pop-up above the fryer while the timer is running
if (popup_timer > 0) {
    var size = 0.4;      // same size as the grill pop-up
    var nudge_x = 0;     // negative = left
    var nudge_y = -20;   // negative = up
    draw_sprite_ext(spr_popup_ingredients, 0, x + sprite_width / 2 + nudge_x, y + nudge_y, size, size, 0, c_white, 1);
}