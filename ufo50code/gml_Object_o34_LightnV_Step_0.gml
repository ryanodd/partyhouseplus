if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        y = -512;
        state++;
    }
}

if (x < camera_get_view_x(view_get_camera(0)))
    instance_destroy();
