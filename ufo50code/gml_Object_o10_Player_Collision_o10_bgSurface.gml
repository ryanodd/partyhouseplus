if (!atSurface)
{
    if (yVel > 0)
    {
        scrSfx(sfx_splash00, 50, false, false);
        
        with (instance_create(x, 58, o10_fxSplash))
            depth = -100;
    }
}

atSurface = true;
