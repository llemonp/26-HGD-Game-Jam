fade_speed = 0.05;
target_room = noone;

if (room == rm_storage || room == rm_game_over) {
	fade_alpha = 1;
	fade_state = 3;
}

else {
	fade_alpha = 0;
	fade_state = 0;
}