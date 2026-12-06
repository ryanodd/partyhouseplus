aliveTime++;

if (x < (camera_get_view_x(view_get_camera(0)) - 16) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 16) || y < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();

if (state == STATE_INACTIVE)
    instance_destroy();

if (aliveTime >= 800)
    instance_destroy();

event_inherited();
