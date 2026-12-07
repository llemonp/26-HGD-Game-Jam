// Bob the arrow up and down
// sin() goes smoothly between -1 and 1 over time,
// times 10 = moves 10 pixels up and down
var bounce = sin(current_time / 200) * 10;

// How big the arrow is drawn (1 = normal, 0.5 = half size)
var size = 0.35;

// How far it bounces back and forth over time
var bounce = sin(current_time / 200) * 10;

// Bounce along the direction the arrow points
// (the arrow is drawn pointing down, so "down" is its angle minus 90)
var bounce_x = lengthdir_x(bounce, image_angle - 90);
var bounce_y = lengthdir_y(bounce, image_angle - 90);

// Draw the arrow rotated by its own angle
draw_sprite_ext(spr_arrow, 0, x + bounce_x, y + bounce_y, size, size, image_angle, c_white, 1);