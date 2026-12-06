event_inherited();
tEscape++;

if (!enterSound)
{
    with (o47_Control)
        scrSfx(soundUfoEnter, 55);
    
    enterSound = true;
}

if (!escape)
{
    if (yy < ystart)
        yy++;
    
    if (shotcharge++ >= 120)
    {
        if (shotnum == 0)
        {
            with (o47_Control)
                scrSfx(soundUfoShot, 60);
        }
        
        scr47EnemyBullet(x, y + 12, 270, 3.5, 6, 8, id);
        
        if (shotnum++ <= 2)
        {
            shotcharge -= 5;
        }
        else
        {
            shotnum = 0;
            shotcharge = 0;
            
            if (tEscape >= 780)
                escape = true;
        }
    }
}
else
{
    yy--;
}

if (!hitstun)
{
    time += 0.1;
    ysp *= 0.9;
    ysp = approach(ysp, yspmax, ugrav);
    yy += ysp;
    var _xsin = sin(time / 6) * 150;
    var _ysin = cos(time / 6) * 16;
    x = round(192 + _xsin);
    y = round(yy + _ysin);
}
