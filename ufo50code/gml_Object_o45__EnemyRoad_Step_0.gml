event_inherited();

if ((x + sprite_width + 5) < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
