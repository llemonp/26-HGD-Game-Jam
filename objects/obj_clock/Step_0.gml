if (!shift_finished) {
	shift_elapsed += delta_time / 1000000;
	
	// going from 0-1 (1 is done)
	var progress = shift_elapsed / shift_duration;
	
	image_index = min(2, floor(progress * 3));
	
	
	if (shift_elapsed >= shift_duration) {
		shift_finished = true;
		image_index = 3;
		
		with (obj_fade) {
			target_room = rm_win_1;
			fade_state = 1;
		}
		
		// Remove the persistent clock and player
		with (obj_character) {
		// Stop zombies and hide the UI during the winning scenes
		with (obj_customer_manager) instance_destroy();
		with (obj_inventory) instance_destroy();
		with (obj_zombie_alert) instance_destroy();
		with (obj_tutorial) instance_destroy();
		    instance_destroy();
		}
		
		instance_destroy();
	}
}
