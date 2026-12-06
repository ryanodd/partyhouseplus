var _target = instance_nearest(x, y, o35_Player);

if (!instance_exists(_target))
{
    instance_destroy();
    exit;
}
else if (instance_exists(oTextBox) || o35_Game.gameState != UnknownEnum.Value_1)
{
    exit;
}

if (isMoving && (alarm[1] % 2 || alarm[1] > 20))
{
    x += xVel;
    y += yVel;
    
    if (isHoming)
    {
        _target = instance_nearest(x, y, o35_Player);
        
        if (!instance_exists(_target))
        {
            instance_destroy();
            exit;
        }
        
        xVel += lengthdir_x(xAcc * 0.1, point_direction(x, y, _target.x, _target.y));
        yVel += lengthdir_y(yAcc * 0.1, point_direction(x, y, _target.x, _target.y));
    }
    else
    {
        xVel += (xAcc * 0.1);
        yVel += (yAcc * 0.1);
    }
    
    if (moveType == 3)
    {
        x = lerp(xstart, xForce, alarm[1] / timeToMove);
        y = lerp(ystart, yForce, alarm[1] / timeToMove);
    }
    
    if (vspeed > 0 || yVel > 0 || y > 129.6)
    {
        depth = 5;
        image_blend = c_white;
    }
}

if (y >= room_height)
    instance_destroy();

enum UnknownEnum
{
    Value_1 = 1
}
