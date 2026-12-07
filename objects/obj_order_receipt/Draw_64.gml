// Fading feature
var fade = 0;

if (instance_exists(obj_fade)) {
	fade = obj_fade.fade_alpha;
}

draw_set_alpha(1 - fade);

if (room == rm_game_over || room == rm_grill || room == rm_fry_game) {
	exit;
}

if (!instance_exists(obj_customer_manager)) {
    exit;
}

var manager = instance_find(obj_customer_manager, 0);

if (!manager.customer_active && !manager.receipt_needs_stamp) {
	exit;
}

if (room == rm_window && manager.complete_order) {
	// Display order receipt (large size)
	draw_sprite_ext(
		spr_order_receipt,
		0,
		-500,
		-260,
		9,
		9,
		0,
		c_white,
		1 - fade
	);

	// Draw burger icon
	draw_sprite_ext(
		spr_full_burger,
		0,
		723,
		158,
		0.13,
		0.13,
		0,
		c_white,
		1 - fade
	);

	// Draw fries icon
	draw_sprite_ext(
		fries_1,
		0,
		795,
		260,
		0.06,
		0.06,
		0,
		c_white,
		1 - fade
	);

	// Draw the quantities
	draw_set_color(c_black);
	draw_set_font(fnt_receipt);

	// Burger quantity
	draw_text(870, 195, "x" + string(manager.required_burger));

	// Fries quantity
	draw_text(870, 270, "x" + string(manager.required_fries));
	
	// DONE button / stamp
	if (manager.receipt_needs_stamp) {
		draw_set_font(fnt_receipt);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);

		if (!manager.receipt_stamped) {
			// Button, lighter when the mouse is over it
			var mx = device_mouse_x_to_gui(0);
			var my = device_mouse_y_to_gui(0);
			var hover = point_in_rectangle(mx, my, btn_x, btn_y, btn_x + btn_w, btn_y + btn_h);

			draw_set_color(hover ? c_red : make_color_rgb(170, 25, 25));
			draw_rectangle(btn_x, btn_y, btn_x + btn_w, btn_y + btn_h, false);
			draw_set_color(c_black);
			draw_rectangle(btn_x, btn_y, btn_x + btn_w, btn_y + btn_h, true);
			draw_set_color(c_white);
			draw_text(btn_x + btn_w / 2, btn_y + btn_h / 2, "DONE");
		}
		else {
			// Red stamp across the receipt
			draw_set_color(c_red);
			draw_text_transformed(870, 220, "PAID", 2.5, 2.5, 15);
		}

		// Reset so other text isn't centered
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
}

else {
	// Display order receipt (small size)
	draw_sprite_ext(
		spr_order_receipt,
		0,
		470,
		-210,
		6,
		6,
		0,
		c_white,
		1 - fade
	);

	// Draw burger icon
	draw_sprite_ext(
		spr_full_burger,
		0,
		1290,
		70,
		0.09,
		0.09,
		0,
		c_white,
		1 - fade
	);

	// Draw fries icon
	draw_sprite_ext(
		fries_1,
		0,
		1345,
		140,
		0.04,
		0.04,
		0,
		c_white,
		1 - fade
	);

	// Draw the quantities
	draw_set_color(c_black);
	draw_set_font(fnt_receipt);

	// Burger quantity
	draw_text(1395, 100, "x" + string(manager.required_burger));

	// Fries quantity
	draw_text(1395, 145, "x" + string(manager.required_fries));
}


draw_set_alpha(1);