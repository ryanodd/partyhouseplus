if (state == 0)
{
    var h = 48 + (32 * type);
    
    if (y > h)
        y -= 4;
    
    if (y == h)
    {
        for (i = 1; i < 3; i++)
            plat[i - 1] = instance_create(x + (16 * i), y, oCliff);
        
        for (i = 0; i < 3; i++)
            plat[i + 2] = instance_create(x + (16 * i), y + 32, oCliff);
        
        if (type < 2)
        {
            if (scrIRandomRange(0, 2) == 0)
                instance_create(x + 16, -16, o34_eOrb);
        }
        
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    if (x < (camera_get_view_x(view_get_camera(0)) - 48))
    {
        for (i = 0; i < 5; i++)
        {
            with (plat[i])
                instance_destroy();
        }
        
        instance_destroy();
    }
}
