// Show the pop-up in the middle of the screen while the timer is running
if (popup_timer > 0) {

    var size = 1;   // 1 = normal, 0.5 = half size

    var pop_x = display_get_gui_width() / 2;
    var pop_y = display_get_gui_height() / 2;

    draw_sprite_ext(spr_popup_zombie, 0, pop_x, pop_y, size, size, 0, c_white, 1);
}