/// @description My first code

// Variables
walkSpeed = 16;
vx = 0;
vy = 0;
dir = 3;
moveRight = 0;
moveLeft = 0;
moveUp = 0;
moveDown = 0;

image_xscale = .4;
image_yscale = .4;

is_transitioning = false;
inventory = [];

if (room == rm_storage) {
	x = 100;
}

if (room == rm_kitchen) {
	x = room_width - sprite_get_width(sprite_index) - 50;
}

// Walking animation variables
facing = "down";
walk_timer = 0;
walk_frame = 0;
animation_speed = 2;
is_walking = false;