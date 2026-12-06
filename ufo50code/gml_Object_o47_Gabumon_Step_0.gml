event_inherited();

if (verify(oPlayer))
{
    dir = point_direction(oPlayer.x, oPlayer.y - ((oPlayer.y - y) / 1.5), x, y) - 180;
    
    if (x > oPlayer.x)
        image_xscale = -1;
    else
        image_xscale = 1;
}

time += 0.05;
motion_set(dir, (sin(time) + 1.25) * 0.8);

if (y > 164)
    event_user(0);
