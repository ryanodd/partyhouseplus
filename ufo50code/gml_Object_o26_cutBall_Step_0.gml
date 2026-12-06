if (o26__Game.state != 106 && o26__Game.state != 107)
{
    hspeed = 0;
    vspeed = 0;
    exit;
}

if (hspeed > -2)
    hspeed -= 0.1;

if (y < origY && vspeed < 4)
    vspeed += 0.2;

if (vspeed > 0 && y > origY)
{
    y = origY;
    
    if (vspeed >= 2)
        vspeed = -vspeed / 2;
    else
        vspeed = 0;
}
