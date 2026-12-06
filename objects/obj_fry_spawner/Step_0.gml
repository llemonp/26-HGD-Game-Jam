spawn_timer++;

// Spawn a fry every interval
if (spawn_timer >= spawn_interval) {
    spawn_timer = 0;

    var fry_x = irandom_range(30, room_width - 30);

    instance_create_layer(fry_x, -30, "Instances", obj_fry);
}