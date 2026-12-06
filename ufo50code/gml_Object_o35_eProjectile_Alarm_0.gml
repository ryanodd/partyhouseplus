isMoving = true;
var _target = instance_nearest(x, y, o35_Player);

if (!instance_exists(_target))
{
    instance_destroy();
    exit;
}
else if (instance_exists(oTextBox) || o35_Game.gameState != 1)
{
    y = yprevious;
    x = xprevious;
    alarm[1]++;
    exit;
}

speed = 0;
visible = true;
image_speed = image_speed_set;

switch (moveType)
{
    case 0:
        yVel = yForce;
        xVel = xForce;
        break;
    
    case 1:
        xVel = lengthdir_x(xForce, point_direction(x, y, _target.x, _target.y));
        yVel = lengthdir_y(yForce, point_direction(x, y, _target.x, _target.y));
        
        if (!isHoming)
        {
            xAcc = lengthdir_x(xAcc, point_direction(x, y, _target.x, _target.y));
            yAcc = lengthdir_y(yAcc, point_direction(x, y, _target.x, _target.y));
        }
        
        break;
    
    case 2:
        xVel = -lengthdir_x(xForce, point_direction(x, y, _target.x, _target.y));
        yVel = -lengthdir_y(yForce, point_direction(x, y, _target.x, _target.y));
        
        if (!isHoming)
        {
            xAcc = lengthdir_x(xAcc, point_direction(x, y, _target.x, _target.y));
            yAcc = lengthdir_y(yAcc, point_direction(x, y, _target.x, _target.y));
        }
        
        break;
    
    case 3:
        xstart = x;
        ystart = y;
        timeToMove = alarm[1];
        break;
    
    default:
        break;
}
