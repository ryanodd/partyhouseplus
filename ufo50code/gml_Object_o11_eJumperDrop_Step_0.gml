if (!active)
    exit;

if (passiveStomp)
{
    if (state == 0)
        state = 1;
}

if (state == 1)
{
    ysp += 0.1;
    y += ysp;
    var ground = instance_place(x, y, oBlockPar);
    
    if (!ground)
        ground = instance_place(x, y, oCliff);
    
    if (ground)
    {
        scrSfx(sfx_glass01, 39);
        var enm = instance_create(x, ground.y - 16, o11_eJumper);
        enm.state = 1;
        enm.image_index = 2;
        enm.active = true;
        instance_destroy();
    }
}
