if (!active)
    exit;

if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        
        if (x >= camera_get_view_x(view_get_camera(0)) && x <= ((camera_get_view_x(view_get_camera(0)) + 384) - 16))
            state++;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        var snum = 0;
        
        for (var i = 0; i < 3; i++)
        {
            if (slime[i] != -1)
            {
                if (instance_exists(slime[i]))
                    snum++;
            }
        }
        
        if (snum < 3)
        {
            var s = instance_create(x + 8, y + 24, o38_eeSlimer);
            s.active = true;
            s.sprite_index = s38_eeSlimerDrop;
            s.state = 1;
            
            for (var i = 0; i < 3; i++)
            {
                if (slime[i] == -1)
                {
                    slime[i] = s;
                    break;
                }
                else if (!instance_exists(slime[i]))
                {
                    slime[i] = s;
                    break;
                }
            }
        }
        
        if (step++ >= 2)
        {
            t = 210;
            step = 0;
            state = 0;
        }
    }
}
