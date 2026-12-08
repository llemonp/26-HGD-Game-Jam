if (alert_timer > 0) {
	var cx = display_get_gui_width()  / 2;
	var cy = display_get_gui_height() / 2;

	// Fade out during the last 15 frames
	var a = min(1, alert_timer / 15);

	// Small shake for the first few frames
	var shake = (alert_timer > alert_time - 10) ? irandom_range(-4, 4) : 0;

	draw_set_alpha(a);
	draw_sprite_ext(spr_food_alert, 0, cx + shake, cy, 5, 5, 0, c_white, a);
}