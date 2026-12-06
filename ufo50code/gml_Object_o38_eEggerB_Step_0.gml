if (t++ >= 12)
{
    t = 0;
    
    if (instance_exists(oPlayer))
    {
        var pdir = point_direction(x, y, oPlayer.x + yOffset, oPlayer.y + yOffset);
        var ad = angle_difference(dir, pdir);
        dir -= (25 * sign(ad));
        dir = scrWrap(dir, 360);
    }
    
    if (step++ == 12)
    {
        step = 0;
        xOffset = scrIRandomRange(-5, 5) * 16;
        yOffset = scrIRandomRange(-5, 5) * 16;
    }
}

sine += 5;
sine = scrWrap(sine, 360);
spd += (dsin(sine) * 0.01);
xx += lengthdir_x(spd, dir);
yy += lengthdir_y(spd, dir);
x = (round((xx - 8) / 16) * 16) + 8;
y = (round((yy - 8) / 16) * 16) + 8;
