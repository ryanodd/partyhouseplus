event_inherited();
rot += rdir;

if (rot < 0)
    rot += 360;
else if (rot >= 360)
    rot -= 360;

if (range < 20)
    range += 0.25;

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 3; j++)
    {
        var n = (i * 3) + j;
        
        if (instance_exists(orb[n]))
        {
            orb[n].x = x + lengthdir_x(range * (j + 1), rot + (180 * i));
            orb[n].y = y + lengthdir_y(range * (j + 1), rot + (180 * i));
        }
    }
}
