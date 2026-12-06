if (state == 0)
{
    if (!verify(dad))
        state = 1;
}
else if (state == 1)
{
    if (t++ >= timer)
    {
        with (o03_Mas)
            scrSfx(soundDestroy, 50);
        
        var fx = scrFX(s03_Explode1, 0.5, x, y);
        fx.depth = 50;
        instance_destroy();
    }
}
