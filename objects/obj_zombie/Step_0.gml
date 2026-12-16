if (instance_exists(obj_customer_manager)) {
    if (obj_customer_manager.customer_active) {
        visible = true;
    }
} else {
	visible = false;
}