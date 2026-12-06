if (t-- <= 0)
{
    t = scrChoose(30, 60, 90);
    var dir = scrIRandomRange(0, 359);
    
    if (verify(oPlayer))
    {
        dir = point_direction(x, y, oPlayer.x, oPlayer.y + 16);
        dir += scrIRandomRange(-45, 45);
    }
    
    if (scrIRandomRange(0, 5) == 0)
        dir += 180;
    
    var spd = scrRandomRange(0.5, 2);
    spd = spdPulse + scrRandomRange(-0.75, 0.75);
    xsp += lengthdir_x(spd, dir);
    ysp += lengthdir_y(spd, dir);
    xsp = clamp(xsp, -2, 2);
    ysp = clamp(ysp, -2, 2);
}

sine += 14;
sine = scrWrap(sine, 360);
ysin += (dsin(sine) * 1.5);
sine2 += 3;
sine2 = scrWrap(sine2, 360);
xsin += (dsin(sine2) * 0.2);

if (xsp != 0)
    xsp *= 0.97;

if (ysp != 0)
    ysp *= 0.97;

if (abs(xsp) < 0.1)
    xsp = 0;

if (abs(ysp) < 0.1)
    ysp = 0;

xx += xsp;
yy += ysp;
x = round(xx + xsin);
y = round(yy + ysin);

if (!scrOnScreenEx(64))
{
    instance_destroy();
    exit;
}

if (tTimeout++ >= 600)
{
    scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}
