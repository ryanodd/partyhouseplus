if (!operational)
    exit;

if (doff != 0)
{
    if (tt++ >= 4)
    {
        tt = 0;
        doff = 0;
    }
}

if (state == 0)
{
    if (place_meeting(x, y + 1, oBlockPar))
        exit;
    
    var p = instance_place(x, y + 1, oPlayer);
    
    if (instance_exists(p))
    {
        if (p.dir == 90)
            exit;
    }
    
    t = -3;
    
    if (doff != 0)
        t -= 5;
    
    state = 1;
}

if (state == 1)
{
    if (t++ >= 1)
    {
        t = 0;
        y += 8;
        doff = 0;
        var land = false;
        
        if (place_meeting(x, y + 1, oBlockPar))
            land = true;
        
        var p = instance_place(x, y + 1, oPlayer);
        
        if (p)
        {
            if (p.dir == 90)
                land = true;
        }
        
        if (land)
        {
            with (o16_Mas)
                scrSfx(soundPushBlock, 25);
            
            state = 0;
        }
    }
}
