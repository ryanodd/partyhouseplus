if (!verify(oPlayer))
    exit;

if (state == 0)
{
    xaim = oPlayer.x - (24 * oPlayer.face);
    yaim = oPlayer.y - 10;
    
    if (t++ >= 180)
    {
        t = 0;
        var snum = instance_number(o24_SecretTrigger);
        
        for (var i = 0; i < snum; i++)
        {
            var ssec = instance_find(o24_SecretTrigger, i);
            secret = collision_rectangle(x - 128, y - 80, x + 128, y + 80, ssec, 0, 0);
            
            if (verify(secret))
            {
                if (!secret.flagged)
                {
                    secret.flagged = true;
                    xaim = secret.x;
                    yaim = secret.y;
                    state = 1;
                    break;
                }
            }
        }
    }
}
else if (state == 1)
{
    if (instance_exists(secret))
    {
        if (place_meeting(x, y, secret))
        {
            with (o24_Mas)
                scrSfx(soundFamiliarHint, 70);
            
            state = 2;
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
    if (t++ >= 90)
    {
        t = 0;
        state = 0;
    }
}
else if (state == 9)
{
    if (t++ >= 90)
    {
        scrFX(s24_FxSmoke, 1/3, x, y);
        instance_destroy();
    }
    
    exit;
}

if (xx < (xaim - 6))
{
    xsp += acc;
    face = 1;
}
else if (xx > (xaim + 6))
{
    xsp -= acc;
    face = -1;
}
else
{
    xsp *= 0.9;
    face = oPlayer.face;
}

if (yy < (yaim - 6))
    ysp += acc;
else if (yy > (yaim + 6))
    ysp -= acc;
else
    ysp *= 0.9;

xsp = clamp(xsp, -1, 1);
ysp = clamp(ysp, -1, 1);
sine += 6;
sine = scrWrap(sine, 360);
ysin += (dsin(sine) * 0.3);
xx += xsp;
yy += ysp;
x = round(xx);
y = round(yy + ysin);
