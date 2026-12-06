if (state == 0)
{
    var p = collision_line(x + 12, y - 8, (x + 80) - 12, y - 8, o24_Player, 0, 0);
    
    if (verify(p))
    {
        if (p.state == 0 || p.state == 3)
        {
            with (o24_Mas)
                scrSfx(soundBridgeDrop, 50);
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    t++;
    
    if ((t % 2) == 0)
    {
        for (var i = 0; i < 5; i++)
            yoff[i] = scrChoose(0, 0, 0, 1, 1, 2);
    }
    
    if (t >= 60)
    {
        t = 0;
        
        if (verify(ground))
        {
            with (ground)
                instance_destroy();
        }
        
        state = 2;
    }
}
else if (state == 2)
{
    t++;
    var _part = floor(t * 0.25);
    yoff[_part] += 2;
    
    if ((t % 4) == 0)
        ydraw[_part - 1] = false;
    
    if (t >= 19)
        instance_destroy();
}
