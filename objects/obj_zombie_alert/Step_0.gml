// Watch the customer manager for a new zombie
if (instance_exists(obj_customer_manager)) {

    var now_active = obj_customer_manager.customer_active;

    // A zombie just arrived (none before, one now)
    if (now_active && !was_active) {
        popup_timer = 60;   // show the pop-up for about 2 seconds
		audio_play_sound(snd_bell, 1, false);   // ding once (false = don't loop)
    }

    // Remember for next frame
    was_active = now_active;
}

// Count the pop-up timer down to 0
if (popup_timer > 0) popup_timer -= 1;

// No alerts on the game over screen
if (room == rm_game_over
    || (instance_exists(obj_customer_manager) && obj_customer_manager.game_over_started)) {
    popup_timer = 0;
    exit;
}