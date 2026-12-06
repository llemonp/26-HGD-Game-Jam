// Fade out
if (fade_state == 1) {
	fade_alpha += fade_speed;
	
	if (fade_alpha >= 1) {
		fade_alpha = 1;
		fade_state = 2;
		room_goto(target_room); // Move to the next transition stage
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