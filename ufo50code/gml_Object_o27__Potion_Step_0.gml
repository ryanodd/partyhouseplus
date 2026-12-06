if (yOff > 0)
{
    yOff--;
    
    if (yOff == 0 && instance_exists(o27__Game))
    {
        if (o27__Game.state != -99)
            scrSfx(sfx_glass00, 40);
    }
}
