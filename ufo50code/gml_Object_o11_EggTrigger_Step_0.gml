if (state == 0)
{
    if (step == 0)
    {
        p = collision_line(xx - 32, yy, xx + 32, yy, oPlayer, 0, 0);
        
        if (p)
        {
            if (abs(xx - p.x) > 16)
                step++;
        }
    }
    else if (step == 1)
    {
        if (instance_exists(p))
        {
            if (p.state == 0)
            {
                if (!collision_line(xx - 32, yy, xx + 32, yy, p, 0, 0) || abs(xx - p.x) <= 16)
                    step = 0;
            }
            else if (p.state == 2)
            {
                if (collision_line(xx, yy - 8, xx, yy - 40, p, 0, 0))
                {
                    step = 0;
                    state = 1;
                }
            }
        }
        else
        {
            step = 0;
        }
    }
}
else if (state == 1)
{
    if (instance_exists(p))
    {
        if (p.state != 3)
        {
            if (t++ >= 20)
            {
                scrSfx(sfx_score02, 65);
                state++;
            }
        }
        else
        {
            t = 0;
            state = 0;
        }
    }
    else
    {
        t = 0;
        state = 0;
    }
}
else if (state == 2)
{
    if (t++ >= 3)
    {
        t = 0;
        var xp = xPlat + (16 * step);
        instance_create(xp, yPlat, o11_EggPlat);
        scrFX(s11_FxExpl, 1/3, xp + 8, yPlat);
        step++;
        
        if (step >= sizPlat)
            state++;
    }
}
