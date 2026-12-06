if (state == -1)
{
    if (y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216) && x < (camera_get_view_x(view_get_camera(0)) + 400))
        state = 0;
}
