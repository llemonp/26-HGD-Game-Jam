// Press Q to stop looking out the window and go back to the kitchen
if (keyboard_check_pressed(ord("Q"))) {
    room_goto(rm_kitchen);
}

// Press E to serve the zombie
if (keyboard_check_pressed(ord("E")) && obj_customer_manager.customer_active) {

    // Start by assuming the order is ready
    var order_ready = true;

    // Not ready if they want a burger and we don't have one
    if (obj_customer_manager.required_burger && global.burger_count < 1) order_ready = false;

    // Not ready if they want fries and we don't have any
    if (obj_customer_manager.required_fries && global.fries_count < 1) order_ready = false;

    if (order_ready) {
        // Use up the food
        global.burger_count = 0;
        global.fries_count = 0;

        // Tell the customer manager this zombie is done
        obj_customer_manager.complete_order = true;
        obj_customer_manager.customer_active = false;
        obj_customer_manager.arrival_timer = 0;

        show_debug_message("Food served!");
    }
    else {
        show_debug_message("You don't have the food yet!");
    }
}