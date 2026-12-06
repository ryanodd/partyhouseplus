if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 120)
    {
        t = 0;
        
        if (x > camera_get_view_x(view_get_camera(0)) && x < ((camera_get_view_x(view_get_camera(0)) + 384) - 16) && instance_number(o38_eeGhorb) < 4 && !verify(spawned))
        {
            with (o38_Mas)
                scrSfx(soundGhorbSpawn, 52, false, false);
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (x < camera_get_view_x(view_get_camera(0)) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 16))
    {
        t = 0;
        state = 0;
    }
    else if (t++ >= 60)
    {
        t = 0;
        spawned = instance_create(x + 8, y + 8, o38_eeGhorb);
        spawned.active = true;
        state = 0;
    }
}
