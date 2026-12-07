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

if (!manager.customer_active || manager.complete_order) {
	exit;
}

// Display order receipt
draw_sprite_ext(
    spr_order_receipt,
    0,
    220,
    -200,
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
    1040,
    80,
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
    1095,
    150,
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
draw_text(1145, 110, "x" + string(manager.required_burger));

// Fries quantity
draw_text(1145, 155, "x" + string(manager.required_fries));

draw_set_alpha(1);