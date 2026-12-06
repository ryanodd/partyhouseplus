event_inherited();
spd = 0;
tAnim = -1;
passive = false;

if (scrIRandomRange(0, 3) == 0)
    passive = true;

if (instance_exists(oPlayer))
{
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);
    dir = round(dir / 30) * 30;
    spd = 2.5;
    
    if (lengthdir_x(spd, dir) < 0)
        face = -1;
    else
        face = 1;
}

image_speed = 0.1;
