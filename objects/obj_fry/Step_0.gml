// Move fry downward
y += fall_speed;

// Destroy if it falls past the bottom
if (y > room_height + 32) {
    instance_destroy();
}

