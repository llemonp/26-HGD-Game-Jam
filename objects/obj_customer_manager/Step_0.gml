var dt = delta_time / 1000000;

// No new zombies if game over
if (game_over_started || room == rm_game_over) exit;

// The order was sold:
// wait for the player to click PAID and show the stamp
if (receipt_needs_stamp) {
	if (receipt_stamped) {
		stamp_timer -= dt;
		if (stamp_timer <= 0) {
			receipt_needs_stamp = false;
			receipt_stamped = false;
			arrival_timer = 0;   // next zombie comes after arrival_delay
		}
	}
	exit;
}

// Waiting for the next zombie
if (!customer_active && !receipt_needs_stamp) {
	
	arrival_timer += dt;
	
	if (arrival_timer >= arrival_delay) {
		
		customer_active = true;
		complete_order = false;
		
		// Generate random order
		required_burger = irandom(3);
		required_fries = irandom(3);
		
		// Make sure the zombie orders at least one item
		if (required_burger == 0 && required_fries == 0) {
			required_burger = 1;
		}
		
				// During the tutorial, zombies only order one burger, so the tutorial steps match
		if (variable_global_exists("tutorial_done") && !global.tutorial_done) {
			required_burger = 1;
			required_fries = 1;
		}
		
		
		// testing
		show_debug_message("Burger needs: " + string(required_burger));
		show_debug_message("Fries needs: " + string(required_fries));
		
		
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