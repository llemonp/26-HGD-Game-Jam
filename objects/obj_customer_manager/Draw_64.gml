// Fading feature
var fade = 0;

if (instance_exists(obj_fade)) {
	fade = obj_fade.fade_alpha;
}

draw_set_alpha(1 - fade);

if (room == rm_game_over || room == rm_grill || room == rm_fry_game) {
	exit;
}

// Cooking timer display when zombie is active
if (customer_active) {
	var progress = cooking_time_remaining / cooking_time_limit;
    progress = clamp(progress, 0, 1);

    // Bar position and size
    var bar_x = display_get_gui_width() / 2 - 150;
    var bar_y = 550;

    var bar_width = 300;
    var bar_height = 18;

    // Background
    draw_set_color(c_black);
    draw_rectangle(
        bar_x,
        bar_y,
        bar_x + bar_width,
        bar_y + bar_height,
        false
    );

    // Choose color based on remaining time
    if (progress > 0.5) {
        draw_set_color(c_lime);
    }
    else if (progress > 0.25) {
        draw_set_color(c_yellow);
    }
    else {
        draw_set_color(c_red);
    }

    // Draw remaining time
    draw_rectangle(
        bar_x,
        bar_y,
        bar_x + (bar_width * progress),
        bar_y + bar_height,
        false
    );
	
	draw_rectangle(
	    bar_x,
	    bar_y,
	    bar_x + bar_width,
	    bar_y + bar_height,
	    true
	);

    draw_set_color(c_white);
}

 draw_set_alpha(1);
 