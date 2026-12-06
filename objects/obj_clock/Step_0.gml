if (!shift_finished) {
	shift_elapsed += delta_time / 1000000;
	
	// going from 0-1 (1 is done)
	var progress = shift_elapsed / shift_duration;
	
	image_index = min(2, floor(progress * 3));
	
	if (shift_elapsed >= shift_duration) {
		shift_finished = true;
		image_index = 3;
	}
}