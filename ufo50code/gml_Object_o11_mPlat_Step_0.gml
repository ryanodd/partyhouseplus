if (!active)
    exit;

if (t > 0)
{
    t--;
    exit;
}

if (msp++ == mSpeed)
{
    msp = 0;
    var turn = instance_place(x, y, o11_mPlatTurn);
    
    if (turn)
    {
        if ((x + 16) == turn.x && y == turn.y)
        {
            if (trn == false)
            {
                trn = true;
                dir += 180;
                
                if (dir > 359)
                    dir -= 360;
                
                t = 60;
                exit;
            }
        }
        else
        {
            trn = false;
        }
    }
    
    xm = lengthdir_x(1, dir);
    ym = lengthdir_y(1, dir);
    
    if (instance_exists(oPlayer))
    {
        for (var i = 0; i < instance_number(oPlayer); i++)
        {
            var p = instance_find(oPlayer, i);
            
            if (place_meeting(x, y - 1, p))
            {
                if (p.y == (y - 8))
                {
                    with (p)
                    {
                        if (state == 0 || state == 1 || state == 5 || state == 6 || state == 7)
                        {
                            var wall = instance_place(x + other.xm, y + other.ym, oBlockPar);
                            
                            if (!wall)
                            {
                                x += other.xm;
                                xx += other.xm;
                                y += other.ym;
                                yy += other.ym;
                                yplat = y;
                            }
                            else if (wall.id == other.id)
                            {
                                x += other.xm;
                                xx += other.xm;
                                y += other.ym;
                                yy += other.ym;
                                yplat = y;
                            }
                        }
                    }
                }
            }
        }
    }
    
    var b = instance_place(x, y - 1, o11_Bullet01);
    
    if (b)
    {
        with (b)
        {
            if (sprite_index == s11_Fire)
            {
                x += other.xm;
                y += other.ym;
            }
        }
    }
    
    var s = instance_place(x, y - 1, o11_eSen);
    
    if (s)
    {
        if (s.y == (y - 16))
        {
            with (s)
            {
                x += other.xm;
                y += other.ym;
            }
        }
    }
    
    s = instance_place(x, y - 1, o11_eStroller);
    
    if (s)
    {
        with (s)
        {
            x += other.xm;
            y += other.ym;
        }
    }
    
    x += xm;
    y += ym;
}
