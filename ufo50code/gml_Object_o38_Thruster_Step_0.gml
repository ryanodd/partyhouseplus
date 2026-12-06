if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 180)
    {
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    t++;
    
    if ((t % 6) == 0)
    {
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (t >= 75)
        {
            t = 0;
            image_index = 2;
            
            if (scrOnScreenEx(0))
            {
                with (o38_Mas)
                    scrSfx(soundThrusterFire, 70);
                
                var _x = x + lengthdir_x(16, dir);
                var _y = y + lengthdir_y(16, dir);
                harm = instance_create(_x, _y, o38__hazard);
                harm.damageValue = 4;
                harm.deletable = true;
                harm.sprite_index = sBlockSq;
                harm.visible = false;
                
                if ((dir % 180) == 0)
                {
                    harm.image_xscale = 1.5;
                    harm.image_yscale = 0.5;
                    harm.y += 4;
                    
                    if (dir == 180)
                        harm.x -= 8;
                }
                else
                {
                    harm.image_xscale = 0.5;
                    harm.image_yscale = 1.5;
                    harm.x += 4;
                    
                    if (dir == 90)
                        harm.y -= 8;
                }
            }
            
            state = 2;
        }
    }
}
else if (state == 2)
{
    t++;
    
    if ((t % 3) == 0)
    {
        if (image_index == 2)
            image_index = 3;
        else
            image_index = 2;
        
        if (t >= 60)
        {
            t = 0;
            image_index = 0;
            
            with (harm)
                instance_destroy();
            
            state = 0;
        }
    }
}
