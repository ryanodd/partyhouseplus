var switchy = instance_place(x, y, oUFOSwitch);

if (instance_exists(switchy))
{
    if (switchy.active)
    {
        with (o03_Mas)
            scrSfx(soundSwitch, 50);
        
        scrFFrame(10);
        
        if (!hit)
        {
            dad.xSpeed += -(face * 0.5);
            hit = true;
        }
        
        switchy.dFlash = 1;
        switchy.active = -1;
        switchy.image_index = 1;
        
        with (o03_SwitchWallInactive)
        {
            if (scrOnScreenEx(0))
                active *= -1;
        }
    }
}

var jacko = instance_place(x, y, oUFOJack);

if (instance_exists(jacko))
{
    with (o03_Mas)
        scrSfx(soundNoDamage, 40);
    
    scrFFrame(10);
    
    if (!hit)
    {
        dad.xSpeed += -(face * 0.5);
        hit = true;
    }
    
    with (jacko)
    {
        t = 0;
        dflash = 1;
        
        if (step < 3)
        {
            step++;
            image_index = step;
            mask_index = mask[step];
        }
    }
}
