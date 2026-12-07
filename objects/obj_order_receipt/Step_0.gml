if (!instance_exists(obj_customer_manager)) exit;

var manager = instance_find(obj_customer_manager, 0);

// Only allow stamping when the receipt needs it
if (!manager.receipt_needs_stamp) exit;

// Receipt position and size
var left = 220;
var top = -200;
var width = sprite_get_width(spr_order_receipt) * 6;
var height = sprite_get_height(spr_order_receipt) * 6;

// Check whether the player clicked inside the receipt
if (obj_customer_manager.receipt_needs_stamp && mouse_check_button_pressed(mb_left)) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (mx >= left && mx <= left + width &&
        my >= top && my <= top + height) {

        manager.receipt_stamped = true;
		manager.receipt_needs_stamp = false;
		manager.arrival_timer = 0;

		show_debug_message("Receipt stamped!");
    }
}