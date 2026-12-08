// Fade out
if (fade_state == 1) {
	fade_alpha += fade_speed;
	
	if (fade_alpha >= 1) {
		fade_alpha = 1;
		fade_state = 2;
		// Back to the start screen = restart the whole game fresh
		if (target_room == rm_start) {
			audio_stop_all();   // stop the old music; obj_music starts it again on the first click
			game_restart();
		}
		else {
			room_goto(target_room);
		}
	}
}

// Fade in
if (fade_state == 3) {
	fade_alpha -= fade_speed;
	
	if (fade_alpha <= 0) {
		fade_alpha = 0;
		fade_state = 0;
	}
}