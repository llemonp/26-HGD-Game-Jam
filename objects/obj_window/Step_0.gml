// Press Q to stop looking out the window and go back to the kitchen
if (keyboard_check_pressed(ord("Q"))) {
    room_goto(rm_kitchen);
}

// Press E to serve the zombie
if (keyboard_check_pressed(ord("E")) && obj_customer_manager.customer_active) {

    // Start by assuming the order is ready
    var order_ready = true;

    // Check burger quantity
    if (global.burger_count < obj_customer_manager.required_burger) order_ready = false;

    // Check fries quantity
    if (global.fries_count < obj_customer_manager.required_fries) order_ready = false;

    if (order_ready) {
        audio_play_sound(snd_zombie, 1, false);   // zombie noise once (false = don't loop)

        // Use up the food
        global.burger_count = 0;
        global.fries_count = 0;

        // Tell the customer manager this zombie is done
        obj_customer_manager.complete_order = true;
        obj_customer_manager.customer_active = false;
        obj_customer_manager.receipt_needs_stamp = true;
        obj_customer_manager.arrival_timer = 0;

        // Finish the tutorial after serving the first zombie (only once)
        if (global.tutorial_step == 7 && !global.tutorial_done) {
            global.tutorial_done = true;
            obj_tutorial.survive_timer = 150;   // show "SURVIVE THE SHIFT" for about 2.5 seconds
        }

        show_debug_message("Food served!");
    }
    else {
		alert_timer = alert_time;   // show "COOK MORE FOOD"
        show_debug_message("You don't have the food yet!");
    }
}

// Count the alert down
if (alert_timer > 0) alert_timer -= 1;