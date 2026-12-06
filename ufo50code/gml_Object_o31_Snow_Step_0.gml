if (state == 0)
{
    if (collision_rectangle(x, y, x + 31, y + 80, oPlayer, 0, 1))
        state++;
}
else if (state == 1)
{
    if (t++ == 30)
    {
        with (o31_Mas)
            scrSfx(soundSnowDrop, 50, false, false);
        
        state++;
    }
}
else if (state == 2)
{
    ySpeed += 0.1;
    y += ySpeed;
    
    if (y >= yS)
    {
        y = yS;
        scrFX(s31_FxPuffC, 0.5, x + 8, yS + 8);
        scrFX(s31_FxPuffC, 0.5, x + 16 + 8, yS + 8);
        scrFX(s31_FxPuffC, 0.5, x + 8, yS + 16 + 8);
        scrFX(s31_FxPuffC, 0.5, x + 16 + 8, yS + 16 + 8);
        instance_destroy();
    }
}
