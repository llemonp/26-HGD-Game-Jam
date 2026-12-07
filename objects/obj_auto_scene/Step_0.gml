// Count up every frame
timer += 1;

// When time's up, go to the next scene
if (timer >= show_time) {

    // Back to the start screen = restart the whole game fresh
    if (next_room == rm_start) game_restart();
    else room_goto(next_room);
	
}