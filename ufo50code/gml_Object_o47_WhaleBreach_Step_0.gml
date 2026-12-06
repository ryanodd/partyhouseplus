if (!preset)
{
    x -= (-spawnSide * 19);
    preset = true;
}

if (active)
{
    if (!set)
    {
        y = 134;
        var _fx = scrFX(s47_WhaleSplash, 0.2, x, y);
        _fx.depth = 1010;
        xsp = -0.25 * spawnSide;
        ysp = -0.75;
        ugrav = 0.02;
        xx = x;
        yy = y;
        image_xscale = -spawnSide;
        image_speed = 0;
        set = true;
    }
    
    ysp += ugrav;
    
    if (ysp > 0)
        image_index = 1;
    
    if (ysp > 0.25)
        image_index = 2;
    
    xx += xsp;
    yy += ysp;
    x = round(xx);
    y = round(yy);
    
    if (y > 136)
    {
        with (o47_Control)
            scrSfx(soundWhaleSplash, 55);
        
        instance_create(x, 134, o47_Tsunami);
        var _fx = scrFX(s47_WhaleSplash, 0.2, x, y);
        _fx.depth = 1010;
        instance_destroy();
    }
}

if (preset)
{
    elpsize += 0.25;
    
    if (elpsize >= 10)
    {
        elpsize = 10;
        active = true;
    }
}
