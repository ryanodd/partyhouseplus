if (!active)
{
    instance_destroy();
    exit;
}

if (t++ >= 10)
{
    t = 0;
    image_index = 1;
}

if (t == 2)
    image_index = 0;

vspeed += 0.1;

if (!hitbreak)
{
    if (life == 1)
    {
        if (vspeed > 0)
            vspeed *= 0.3;
        
        hitbreak = true;
    }
}

if (y > (camera_get_view_y(view_get_camera(0)) + 224))
    instance_destroy();
