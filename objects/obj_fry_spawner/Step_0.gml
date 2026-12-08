spawn_timer++;

if (spawn_timer >= spawn_interval) {
    spawn_timer = 0;

    // Get camera position and width
    var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam);
    var cam_width = camera_get_view_width(cam);

    // Random position across visible screen
    var fry_x = irandom_range(
        floor(cam_x + 30),
        floor(cam_x + cam_width - 30)
    );

    instance_create_layer(
        fry_x,
        camera_get_view_y(cam) - 30,
        "Instances",
        obj_fry
    );
}