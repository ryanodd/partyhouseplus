if (t++ >= 4)
{
    t = 0;
    y++;
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16))
    instance_destroy();
