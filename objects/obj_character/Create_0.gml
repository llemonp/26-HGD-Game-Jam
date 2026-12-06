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

image_xscale = 1.25;
image_yscale = 1.25;

is_transitioning = false;
inventory = [];

if (room == rm_storage) {
	x = 100;
}

if (room == rm_kitchen) {
	x = room_width - sprite_get_width(sprite_index) - 50;
}
