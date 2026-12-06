if (!(dropped >= 0 || dropped <= -99))
    exit;

orbit_dist = lerp(orbit_dist, min(8 * (collectedNum + 1), 24), 0.2);

if (collectedNum > 0)
{
    orbit_angle += max(6 - collectedNum, 1);
    x = orbit_x + lengthdir_x(orbit_dist, orbit_angle);
    y = orbit_y + lengthdir_y(orbit_dist, orbit_angle);
}
else
{
    orbit_angle += 2;
    x = orbit_x + lengthdir_x(orbit_dist, orbit_angle);
    y = orbit_y + lengthdir_y(orbit_dist, orbit_angle * 1.63);
}

if (dropped > -99)
    dropped = max(dropped - 1, 0);

if (canMove)
{
    xVel *= 0.8;
    
    if (!position_meeting(orbit_x, orbit_y + 16, obj_floor))
        yVel = approach(yVel, 1, 0.1);
    else
        yVel = 0;
    
    if (!position_meeting(orbit_x + xVel, orbit_y, obj_floor))
        orbit_x += xVel;
    
    if (!position_meeting(orbit_x, orbit_y + yVel, obj_floor))
        orbit_y += yVel;
}
