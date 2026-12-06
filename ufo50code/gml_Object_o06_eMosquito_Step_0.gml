if (scr06_EnemyHandleCutscene())
    exit;

if (!active)
{
    if (collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06__Wall, 0, 0) == -4)
        active = true;
    
    exit;
}

if (latchOn != -4 && instance_exists(latchOn))
{
    x = latchOn.x;
    y = latchOn.y;
    z = latchOn.z + 12;
    
    if (latchOn.state == UnknownEnum.Value_1 || latchOn.state == UnknownEnum.Value_2)
    {
        latchOn = -4;
        exit;
    }
    
    playerCollide = false;
    mySpd = 0;
    zVel = 0;
    
    if (latchOn.isMoving)
    {
        if (playerTracking)
        {
            playerTracking = false;
            latchCount -= 1;
            o06__Game.golfStrokes = max(o06__Game.golfStrokes - 1, 0);
        }
        else
        {
            distFromLast += point_distance(x, y, xprevious, yprevious);
            
            if (distFromLast > 64)
            {
                scrSfx(sfx_damage11, 60);
                distFromLast = 0;
                
                with (o06__Game)
                    golfStrokes = max(golfStrokes - 1, 0);
            }
        }
    }
    else
    {
        image_index = 0;
        playerTracking = true;
        
        if (latchCount <= 0)
        {
            latchOn = -4;
            zVel = 8;
            latchCount = 3;
        }
    }
    
    exit;
}
else
{
    var _resetPos = scr06_EnemyOutOfView();
    
    if (_resetPos > 0)
    {
        if (_resetPos == 2)
            event_user(1);
        
        exit;
    }
    
    latchOn = -4;
}

if (isHurt == 0)
{
    z = max(z + zVel, 0);
    zVel = approach(zVel, 0, 0.5);
    image_speed = 0.5;
    image_angle = 0;
    
    with (o06_zPlayer)
    {
        if (point_distance(other.x, other.y, other.pursuePointX, other.pursuePointY) < 4)
        {
            other.pursuePointX = x + (ballSpeedHorz * 16);
            other.pursuePointY = y + (ballSpeedVert * 16);
        }
        
        if (ballSpeed > 0 && isMoving)
        {
            other.pursuePointX = approach(other.pursuePointX, x, 1.5);
            other.pursuePointY = approach(other.pursuePointY, y, 1.5);
            other.mySpd = approach(other.mySpd, ballSpeed * 0.75, 1);
            other.myDir = point_direction(other.x, other.y, other.pursuePointX, other.pursuePointY);
            
            if (x < other.x)
                other.image_xscale = 1;
            else if (x > other.x)
                other.image_xscale = -1;
            
            other.z = min(other.z, approach(other.z, clamp(min(point_distance(other.x, other.y, other.pursuePointX, other.pursuePointY), point_distance(other.x, other.y, x, y)) / 2, 8, 48), min(other.mySpd / 2, 4)));
        }
        else
        {
            other.pursuePointX = x;
            other.pursuePointY = y;
            other.mySpd *= 0.8;
        }
    }
    
    var _canLatch = true;
    
    with (o06_eMosquito)
    {
        if (id != other.id)
        {
            if (latchOn != -4)
            {
                _canLatch = false;
                break;
            }
            
            if (point_distance(x, y, other.x, other.y) < 8)
            {
                x = other.x + lengthdir_x(8, point_direction(other.x, other.y, x, y));
                y = other.y + lengthdir_y(8, point_direction(other.x, other.y, x, y));
            }
        }
    }
    
    if (z <= 16 && zVel == 0)
        playerCollide = true;
    else
        playerCollide = false;
    
    if (!_canLatch)
    {
        if (z < 32)
            zVel = 4;
        
        mySpd = 0;
    }
}
else
{
    zVel -= 0.5;
    
    if (z <= 0)
    {
        zVel = 0;
        mySpd = 0;
        image_angle = 180;
        image_speed = 0;
        image_index = 0;
        playerCollide = true;
    }
    else
    {
        image_angle += (90 * image_xscale);
    }
    
    z = max(z + zVel, 0);
    
    with (o06_zPlayer)
    {
        if (isMoving)
        {
            other.playerTracking = true;
        }
        else if (other.playerTracking)
        {
            other.playerTracking = false;
            other.isHurt--;
            
            if (other.isHurt == 0)
                other.zVel = 4;
        }
    }
}

x += lengthdir_x(mySpd, myDir);
y += lengthdir_y(mySpd, myDir);

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
