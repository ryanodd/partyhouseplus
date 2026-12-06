if (atRest && vacuum)
{
    if (instance_exists(oPlayer) && !instance_exists(oTextBox))
    {
        var dist = point_distance(oPlayer.x, oPlayer.y, x, y) - 18;
        
        if (dist < 64)
        {
            direction = point_direction(x, y, oPlayer.x, oPlayer.y);
            speed = (64 - dist) / 32;
        }
    }
}
else
{
    if (zVel > -4)
        zVel -= grav;
    
    z += zVel;
}

if (z <= 0)
{
    speed = approach(speed, 0, 0.5);
    
    if (abs(zVel) < 1)
    {
        z = 0;
        zVel = 0;
        atRest = true;
    }
    else
    {
        zVel = -zVel * 0.5;
    }
}
