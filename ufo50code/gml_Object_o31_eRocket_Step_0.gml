if (state == 0)
{
    if (collision_rectangle(xx - 16, yy - 16, xx + 32, yy + 16, oPlayer, 0, 0))
    {
        with (o31_Mas)
            scrSfx(soundRocketLaunch, 40, false, false);
        
        state = 1;
    }
}
else if (state == 1)
{
    y += ysp;
    
    if (ysp > -16)
        ysp -= 1;
    
    if (t++ >= 1)
    {
        t = 0;
        var fx = scrFX(s31_FxPuffSmall, 1/3, x + 8, y + 16);
        fx.depth = depth + 1;
    }
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 64))
    {
        x = xx;
        y = yy;
        yOff = -400;
        image_index = 1;
        state++;
    }
}
else if (state == 2)
{
    yOff += 6;
    
    if (yOff >= 0)
    {
        with (o31_Mas)
            scrSfx(soundExplosion[scrIRandom(2)], 50, false, false);
        
        instance_create(x, y, o31_ExplosionB);
        instance_destroy();
    }
}
