if (!scrOnScreenEx(96))
{
    instance_destroy();
    exit;
}

rattle *= -0.5;

if (position_meeting(x, y, oBlockPar) && position_meeting(x, y - 16, oBlockPar))
    zGround = approach(zGround, 32, 8);
else if (position_meeting(x, y, o32_dWaterWay))
    zGround = -32;
else
    zGround = approach(zGround, 0, 8);

if (target == -4)
{
    stateTime--;
    zHeight = approach(zHeight, 48 + lengthdir_x(4, (stateTime / 100) * 1080), 1);
    direction += lengthdir_x(2, current_time div 100);
    
    if (stateTime <= 0)
    {
        if (speed == 0)
        {
            speed = 4;
            direction = scrRandom(360);
        }
        else
        {
            speed = 0;
        }
        
        stateTime = 100;
    }
    
    target = collision_circle(x, y, 96, o32_Dude, 0, 0);
}
else if (instance_exists(target))
{
    direction = point_direction(x, y, target.x, target.y);
    speed = min(point_distance(x, y, target.x, target.y), 3);
    
    if (speed < 2)
        zHeight = max(zHeight - 1, zGround);
    
    if (zHeight == zGround)
    {
        with (target)
            instance_destroy();
        
        target = -4;
        abducted++;
        speed = 0;
        stateTime = 60;
    }
}

depth = -zHeight;
