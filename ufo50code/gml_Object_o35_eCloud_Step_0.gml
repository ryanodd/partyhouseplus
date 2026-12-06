if (!instance_exists(o35_Player))
{
    instance_destroy();
    exit;
}

if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 48))
{
    if (speed > 0)
        speed -= 0.1;
}

if (alarm[0] < 30)
    visible = (alarm[0] % 3) != 0;
