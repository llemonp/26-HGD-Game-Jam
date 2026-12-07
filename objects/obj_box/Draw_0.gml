if (near) {
    // Draw the E prompt picture above the box
    draw_sprite(spr_prompt_e, 0, x, y - 40);

    // Name settings
    var text_size = 1.5;
    var name_x = x + sprite_width / 2;   // center of the box
    var name_y = y - 110;                // how high above the box (bigger = higher)
    var pad = 6;                         // space between the text and the box edge

    // How big the name is, so the background fits around it
    draw_set_font(-1);
    var w = string_width(ingredient) * text_size;
    var h = string_height(ingredient) * text_size;

    // Black see-through background behind the name
    draw_set_colour(c_black);
    draw_set_alpha(0.6);
    draw_rectangle(name_x - w / 2 - pad, name_y - pad, name_x + w / 2 + pad, name_y + h + pad, false);
    draw_set_alpha(1);

    // The name in white, centered
    draw_set_colour(c_white);
    draw_set_halign(fa_center);
    draw_text_transformed(name_x, name_y, ingredient, text_size, text_size, 0);
    draw_set_halign(fa_left);   // back to normal for other text
}