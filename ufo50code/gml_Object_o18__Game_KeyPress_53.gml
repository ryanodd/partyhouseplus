exit;

with (o18__Block)
{
    if (x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216) && val != 0)
        instance_destroy();
}

with (o18_Door)
{
    if (x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216))
        instance_destroy();
}
