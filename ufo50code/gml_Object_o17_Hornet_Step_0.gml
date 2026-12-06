event_inherited();

if (instance_exists(oPlayer))
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);

if (state == 0)
{
    hspeed = 0.5;
    
    if (vspeed < 3)
        vspeed += 0.01;
}
else if (state == 1)
{
    hspeed = -0.5;
    
    if (vspeed < 3)
        vspeed += 0.01;
}
