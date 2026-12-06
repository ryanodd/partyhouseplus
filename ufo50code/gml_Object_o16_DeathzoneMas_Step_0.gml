if (state == 10)
{
    if (place_meeting(x, y, oPlayer))
        state = 11;
}
else if (state == 11)
{
    if (scrOnScreenEx(0))
        state = 0;
}
else if (t++ >= timer)
{
    t = 0;
    
    if (!scrOnScreenEx(0) || !instance_exists(oPlayer))
    {
        with (o16_Deathzone)
        {
            x = -10000;
            t = 0;
            state = 0;
        }
        
        instance_destroy();
        exit;
    }
    
    if (state == 0)
    {
        with (o16_Mas)
            scrSfx(soundDeathZone, 30);
        
        with (o16_Deathzone)
        {
            x = xx;
            image_index = 1;
            t = 0;
            state = 1;
        }
        
        state = 1;
    }
    else
    {
        with (o16_Deathzone)
        {
            x = -10000;
            state = 0;
        }
        
        state = 0;
    }
}
