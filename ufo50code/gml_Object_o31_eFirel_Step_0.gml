if (!core)
{
    t++;
    sine = scrWrap(sine - 10, 360);
    y += lengthdir_y(0.25, sine);
    
    if (t == 10)
        invincible = 0;
    
    if (t == 180)
    {
        instance_destroy();
        exit;
    }
}

if (!scr31_OnScreen())
    instance_destroy();
