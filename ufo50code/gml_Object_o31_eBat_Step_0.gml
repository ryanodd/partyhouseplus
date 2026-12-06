if (runIn)
{
    if (scr31_OnScreen(16))
        runIn = false;
}

if (state == 0)
{
    xx += lengthdir_x(spd, dir);
    yy += lengthdir_y(spd, dir);
    x = round(xx);
    y = round(yy);
    
    if (t-- <= 0)
    {
        t = scrIRandomRange(1, 2) * 15;
        
        if (adjust < 2)
        {
            adjust++;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t-- <= 0)
    {
        t = scrIRandomRange(1, 4) * 30;
        var p = scr31_pFind(x, y, 1);
        
        if (p != -1)
        {
            dir = point_direction(x, y, p.x, p.y - 8);
            dir += scrIRandomRange(-45, 45);
            dir = scrQuantize(dir, 10);
            dir = scrWrap(dir, 360);
        }
        
        state = 0;
    }
}
