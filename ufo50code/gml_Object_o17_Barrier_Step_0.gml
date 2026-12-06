event_inherited();

if (state == 0)
{
    direction = 270;
    speed = 2;
    
    if (y > 32)
    {
        y = 32;
        moveCount = moveCountMax;
        speed = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 2;
}
else if (state == 2)
{
    direction = 270;
    speed = 2;
}

if (tKill != -1)
{
    if (tKill-- <= 0)
    {
        for (var i = 0; i < 5; i++)
            mute(soundBreak[i]);
        
        scrSfx(soundBreak[scrIRandomRange(0, 4)], 29);
        var o = instance_place(x - 16, y, o17_Barrier);
        
        if (o)
            o.tKill = 5;
        
        o = instance_place(x + 16, y, o17_Barrier);
        
        if (o)
            o.tKill = 5;
        
        var r = scrIRandomRange(1, 3);
        
        repeat (r)
        {
            var fx = instance_create(x + scrIRandomRange(-24, 24), y + scrIRandomRange(-12, 12), o17_Debris);
            fx.sprite_index = s17_BarrierDebris;
            fx.image_index = scrChoose(0, 1);
        }
        
        nullDeath = true;
        instance_destroy();
    }
}
