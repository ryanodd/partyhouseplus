if (!active)
    exit;

if (state == 0)
{
    if ((face == -1 && x <= ((camera_get_view_x(view_get_camera(0)) + 384) - 64)) || (face == 1 && x <= (camera_get_view_x(view_get_camera(0)) + 64)))
    {
        scrSfx(sfx_spawn00, 55);
        
        with (o11_eGhost)
        {
            if (scrOnScreenEx(0) && state == 0)
            {
                image_speed = 0.05;
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 40)
    {
        t = 0;
        invincible = 0;
        dangerous = true;
        state++;
    }
}
else if (state == 2)
{
    x += ((1/3) * face);
    sine += 3;
    
    if (sine > 360)
        sine -= 360;
    
    y += (sin(degtorad(sine)) * 1.6);
    
    if (t++ == 480)
        instance_destroy();
}
