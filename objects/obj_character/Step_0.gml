/// @description Player movement
if (room == rm_grill) exit;
if (is_transitioning) {
	exit;
}

// Calculate movement
vx = ((moveRight - moveLeft) * walkSpeed);

// If idle
if (vx == 0) {
	
}

// If moving
if (vx != 0) {
	x += vx;
}

if (room == rm_storage) {
	x = clamp(x, 0, 1000);
}

else {
	x = clamp(x, 0, room_width - sprite_get_width(sprite_index));
}


// Room transition - kitchen to storage
if (room == rm_kitchen && x >= (room_width - sprite_get_width(sprite_index)) && !is_transitioning) {
	is_transitioning = true;
	
	with (obj_fade) {
		target_room = rm_storage;
		fade_state = 1;
	}
}

// Room transition - storage to kitchen
if (room == rm_storage && x <= 90 && !is_transitioning) {
	is_transitioning = true;
	
	with (obj_fade) {
		target_room = rm_kitchen;
		fade_state = 1;
	}
}