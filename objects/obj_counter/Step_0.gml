near = distance_to_object(obj_character) < 32;

if (near && keyboard_check_pressed(ord("E"))) {
	var order_ready = true;
	
	// Check burger order
	if (obj_customer_manager.needs_burger && global.burger_count < 1) {
		order_ready = false;
	}
	
	// Check fries order
	if (obj_customer_manager.needs_fries && global.fries_count < 1) {
		order_ready = false;
	}
	
	if (order_ready) {
		// Reset food inventory
		global.burger_count = 0;
		global.fries_count = 0;
		
		// Update customer manager
		with (obj_customer_manager) {
			complete_order = true;
			customer_active = false;
			arrival_timer = 0;
		}
		
		// testing
		show_debug_message("Food submitted!");
	}
	
	else {
		show_debug_message("You haven't prepared enough food!");
	}
}