event_inherited();

if (big)
{
    var o = instance_place(x - 16, y, o17_Barrier);
    
    if (o)
        o.tKill = 30;
    
    o = instance_place(x + 16, y, o17_Barrier);
    
    if (o)
        o.tKill = 30;
}

if (!nullDeath)
{
    var r = scrIRandomRange(1, 3);
    
    repeat (r)
    {
        var fx = instance_create(x + scrIRandomRange(-24, 24), y + scrIRandomRange(-12, 12), o17_Debris);
        fx.sprite_index = s17_BarrierDebris;
        fx.image_index = scrChoose(0, 1);
    }
}
