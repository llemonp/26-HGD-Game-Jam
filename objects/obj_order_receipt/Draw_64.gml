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

if (manager.receipt_needs_stamp == false && manager.complete_order) {
    draw_sprite_ext(spr_skull_stamp, 0, 400, 200, 4, 4, 0, c_white, 1 - fade);
}

draw_set_alpha(1);