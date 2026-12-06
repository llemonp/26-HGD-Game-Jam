if (!shift_finished) {
	shift_elapsed += delta_time / 1000000;
	
	// going from 0-1 (1 is done)
	var progress = shift_elapsed / shift_duration;
	
	image_index = min(2, floor(progress * 3));
	
	if (room == rm_grill || room == rm_game_over) {
		instance_destroy();
	}
	
	if (shift_elapsed >= shift_duration) {
		shift_finished = true;
		image_index = 3;
		
		with (obj_fade) {
			target_room = rm_game_over;
			fade_state = 1;
		}
		
		// Remove the persistent clock and player
		with (obj_character) {
		    instance_destroy();
		}
		
		instance_destroy();
	}
}
