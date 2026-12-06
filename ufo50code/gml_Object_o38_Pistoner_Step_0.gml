if (!active)
    exit;

if (state == 0)
{
    if (t++ == 120)
    {
        t = 0;
        image_index++;
        state = 1;
    }
}

if (state == 1)
{
    if (t++ == 2)
    {
        t = 0;
        image_index++;
        
        if (x > (camera_get_view_x(view_get_camera(0)) + 32) && x < ((camera_get_view_x(view_get_camera(0)) + 384) - 32) && y > (camera_get_view_y(view_get_camera(0)) + 16) && y < ((camera_get_view_y(view_get_camera(0)) + 216) - 16))
        {
            with (o38_Mas)
                scrSfx(soundPistonerClose, 50, false, false);
            
            hit = instance_create(x, y, o38_PistonerHit);
        }
        
        state = 2;
    }
}

if (state == 2)
{
    if (t++ == 26)
    {
        t = 0;
        image_index++;
        
        with (hit)
            instance_destroy();
        
        state = 3;
    }
}

if (state == 3)
{
    if (t++ == 2)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
