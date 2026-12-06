if (!init)
{
    var n = 0;
    
    for (var i = 30; i >= 0; i--)
    {
        if (global.g16_lvClear[i] == UnknownEnum.Value_0)
            continue;
        
        n++;
    }
    
    if (n >= trig)
    {
        x += xx;
        y += yy;
    }
    
    if (global.g16_cs != -1)
    {
        if ((global.g16_cs == 0 && trig == 1) || (global.g16_cs == 1 && trig == 4) || (global.g16_cs == 2 && trig == 9) || (global.g16_cs == 3 && trig == 9) || (global.g16_cs == 4 && trig == 14) || (global.g16_cs == 6 && trig == 22))
        {
            x -= xx;
            y -= yy;
            t = -dly;
            step = 0;
            state = 10;
        }
    }
    
    init = true;
}

if (state == 10)
{
    if (t++ == 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 11)
{
    if (t++ == 5)
    {
        t = 0;
        x += sign(xx);
        y += sign(yy);
        step++;
        
        if (step == 16)
            state++;
    }
}

enum UnknownEnum
{
    Value_0
}
