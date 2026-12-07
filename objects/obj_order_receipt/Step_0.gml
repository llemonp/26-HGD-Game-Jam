if (!instance_exists(obj_customer_manager)) exit;

var manager = instance_find(obj_customer_manager, 0);

// Only run in the window scene
if (room != rm_window) exit;

// Only allow stamping when the receipt needs it
if (!manager.receipt_needs_stamp || manager.receipt_stamped) exit;

// Receipt position and size
var left = 220;
var top = -200;
var width = sprite_get_width(spr_order_receipt) * 6;
var height = sprite_get_height(spr_order_receipt) * 6;

// Check whether the player clicked the PAID button
if (mouse_check_button_pressed(mb_left)) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (point_in_rectangle(mx, my, btn_x, btn_y, btn_x + btn_w, btn_y + btn_h)) {
		manager.receipt_stamped = true;
		manager.stamp_timer = 1;         
		
		show_debug_message("Receipt stamped!");
	}
}