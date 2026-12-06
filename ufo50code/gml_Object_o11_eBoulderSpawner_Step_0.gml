if (!init)
{
    if (instance_position(x - 8, y + 8, oBlockPar))
        face = 1;
    
    init = true;
}

if (!active)
    exit;

if (t++ >= 290)
{
    t = 0;
    
    if (type == 0)
    {
        var b = instance_create(x + 8, y + 8, o11_eBoulder);
        b.face = face;
        b.image_index = color;
    }
    else
    {
        var xs = 0;
        
        if (face == 1)
            xs = 16;
        
        var b = instance_create(x + (xs * face), y, o11_eBoulder);
        b.face = face;
        b.sprite_index = s11_eBoulderBig;
        b.type = 1;
        b.yDieOffset = -16;
        b.ybOff = -16;
        b.explosion = 1;
    }
}
