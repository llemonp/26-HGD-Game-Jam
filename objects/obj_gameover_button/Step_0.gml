// Don't accept clicks while the screen is fading in or out
var fading = instance_exists(obj_fade) && obj_fade.fade_state != 0;

hover = !fading && position_meeting(mouse_x, mouse_y, id);

if (hover && mouse_check_button_pressed(mb_left)) {
	// Reset the last attempt
	global.burger_count = 0;
	global.fries_count  = 0;
	global.strikes      = 0;
	
	// destroy persistent objects, rm_kitchen will create fresh ones
	with (obj_customer_manager) instance_destroy();
	with (obj_zombie_alert)     instance_destroy();
	with (obj_inventory)        instance_destroy();
	with (obj_character)        instance_destroy();

	// If they lost during the tutorial, restart the tutorial
	if (variable_global_exists("tutorial_done") && !global.tutorial_done) {
		global.tutorial_step = 0;
	}
	
	with (obj_fade) {
		if (other.action == "retry") target_room = rm_kitchen;
		else target_room = rm_start;
		
		fade_state = 1;   // fade out, then obj_fade changes room
	}
}