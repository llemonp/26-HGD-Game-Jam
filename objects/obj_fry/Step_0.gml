// Move fry downward
y += fall_speed;

// Destroy when it leaves the room
if (y > room_height + 32) {
    instance_destroy();
}