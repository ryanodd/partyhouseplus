function scrDrawMenuBorderCentered(arg0, arg1, arg2)
{
    scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + floor((384 - arg1) / 2), camera_get_view_y(view_get_camera(0)) + arg0, arg1, arg2);
}
