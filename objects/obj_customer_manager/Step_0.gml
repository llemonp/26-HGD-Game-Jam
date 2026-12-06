var dt = delta_time / 1000000;

// Waiting for the next zombie
if (!customer_active) {
	
	arrival_timer += dt;
	
	if (arrival_timer >= arrival_delay) {
		
		customer_active = true;
		complete_order = false;
		
		// Generate random order
		var order_type = irandom(2);

		needs_burger = (order_type == 0 || order_type == 2);
		needs_fries = (order_type == 1 || order_type == 2);
		
		// testing
		show_debug_message("Burger needs: " + string(needs_burger));
		show_debug_message("Fries needs: " + string(needs_fries));
		
		
		cooking_time_remaining = cooking_time_limit;
		
		// Reset for the next customer
		arrival_timer = 0;
		
		show_debug_message("Zombie arrived!");
	}
}

// If customer is waiting
else {
	
	cooking_time_remaining -= dt;
	
	
	// If not complete order
	if (cooking_time_remaining <= 0 && !complete_order && !game_over_started) {
		
		cooking_time_remaining = 0;
		
		show_debug_message("TIME'S UP! GAME OVER!");
		
		customer_active = false;
		
		game_over_started = true;
		
		with (obj_fade) {
			target_room = rm_game_over;
			fade_state = 1;
		}
		
		with (obj_character) {
			instance_destroy();
		}
		
	}
}