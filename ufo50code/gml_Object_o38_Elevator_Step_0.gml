var spew = instance_place(x, y - 1, o38_eeSpewer);

if (state == 0)
{
    if (t++ >= 45)
    {
        t = 0;
        
        if (spew)
            spew.damageValue = 2;
        
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 1)
    {
        t = 0;
        var xm = lengthdir_x(1, dir);
        var ym = lengthdir_y(1, dir);
        var p = instance_place(x, y - 1, oPlayer);
        
        if (p)
        {
            if (p.state == 0)
            {
                if ((!p.crouch && p.y == (y - 16)) || (p.crouch && p.y == (y - 8)))
                {
                    p.x += xm;
                    p.xx += xm;
                    p.y += ym;
                    p.yy += ym;
                }
            }
        }
        
        if (spew)
        {
            spew.x += xm;
            spew.y += ym;
        }
        
        x += xm;
        y += ym;
        var stopper = instance_place(x, y, o38_ElevatorStop);
        
        if (stopper)
        {
            if (((dir == 0 || dir == 180) && x == stopper.x) || ((dir == 90 || dir == 270) && y == stopper.y))
            {
                if (spew)
                    spew.damageValue = 0;
                
                state++;
            }
        }
    }
}
else if (state == 2)
{
    if (t++ >= 45)
    {
        t = 0;
        
        if (spew)
        {
            spew.x = xstart + 16;
            spew.y = ystart - 16;
        }
        
        x = xstart;
        y = ystart;
        state = 0;
    }
}
