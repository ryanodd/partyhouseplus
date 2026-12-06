if (!active)
    exit;

rot += spd;
rot = scrWrap(rot, 360);

for (var i = 0; i < 2; i++)
{
    if (verify(orb[i]))
    {
        orb[i].x = round(x + 8 + lengthdir_x(32, rot + (180 * i)));
        orb[i].y = round(y + 8 + lengthdir_y(32, rot + (180 * i)));
    }
}
