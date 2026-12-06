if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
    exit;

if (!instance_exists(o34_eRag))
{
    if (t++ >= 120)
    {
        t = 0;
        instance_create(x + 16, y + 24, o34_eRag);
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) + 48))
    instance_destroy();
