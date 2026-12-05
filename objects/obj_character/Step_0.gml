/// @description Player movement

// Calculate movement
vx = ((moveRight - moveLeft) * walkSpeed);

// If idle
if (vx == 0) {
	
}

// If moving
if (vx != 0) {
	x += vx;
}

x = clamp(x, 0, room_width - sprite_get_width(sprite_index));

if (is_transitioning) {
	exit;
}

// Room transition to the storage
if (room == rm_kitchen && x >= (room_width - sprite_get_width(sprite_index)) * 0.9 && !is_transitioning) {
	is_transitioning = true;
	
	with (obj_fade) {
		fade_state = 1;
	}
}

// Set the entry position in storage
if (room == rm_storage) {
	x = 100;
}