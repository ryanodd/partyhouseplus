if (state == 0)
{
    if (y <= ((camera_get_view_y(view_get_camera(0)) + 216) - 32))
    {
        y = (camera_get_view_y(view_get_camera(0)) + 216) - 32;
        vspeed = 0;
        state = 1;
        shootCount = 0;
        lifeCount = 180;
    }
}
else if (state == 1)
{
    if (shootCount > 0)
    {
        shootCount -= 1;
    }
    else
    {
        if (!sfxTrig)
        {
            scrSfx(sfx_magic01, 60, false, false);
            sfxTrig = true;
        }
        
        instance_create(x, y - 16, o17_geeBlast);
        shootCount = 3;
    }
    
    if (lifeCount > 0)
    {
        lifeCount -= 1;
    }
    else
    {
        vspeed = 2;
        state = 2;
    }
}
else if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
{
    instance_destroy();
}
