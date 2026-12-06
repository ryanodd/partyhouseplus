if (fallInWater > 0)
{
    fallInWater += 2;
    zHeight = -lengthdir_y(32, (fallInWater / 100) * 180);
    x = lerp(fallFromX, fallInX, fallInWater / 100);
    y = lerp(fallFromY, fallInY, fallInWater / 100);
    faceDir += 10;
    image_index = round((faceDir % 360) / 45);
    
    if (fallInWater >= 100 && !place_meeting(x, y, o32_dWaterWay))
    {
        fallInWater = 0;
        zHeight = 0;
    }
    else if (fallInWater >= 100)
    {
        with (scrFX(s32_SlimeSplash, 0.5, x, y))
        {
            image_speed = 0.2;
            hspeed = 0.5;
            vspeed = -0.5;
        }
        
        with (scrFX(s32_SlimeSplash, 0.5, x, y))
        {
            image_speed = 0.2;
            hspeed = -0.5;
            vspeed = -0.5;
            image_xscale = -1;
        }
        
        with (scrFX(s32_SlimeSplash, 0.5, x, y))
        {
            image_speed = 0.2;
            hspeed = 0.5;
            vspeed = 0.2;
        }
        
        with (scrFX(s32_SlimeSplash, 0.5, x, y))
        {
            image_speed = 0.2;
            hspeed = -0.5;
            vspeed = 0.2;
            image_xscale = -1;
        }
        
        instance_destroy();
    }
    
    exit;
}

if (place_meeting(x, y, o32_dWaterWay))
{
    var _s = point_distance(x, y, x + xVel, y + yVel);
    var _d = point_direction(x, y, x + xVel, y + yVel);
    fallInWater = 1;
    fallFromX = x;
    fallFromY = y;
    fallInX = x + lengthdir_x(max(_s, 64), _d);
    fallInY = y + lengthdir_y(max(_s, 64), _d);
}

if (point_distance(x, y, destinationX, destinationY) < 16)
{
    var _tries = 0;
    var _lr = lastRoad;
    
    with (o32_dRoad)
    {
        if (place_meeting(x, y, other.id))
        {
            if (image_xscale > image_yscale)
            {
                var _x = 0;
                var _xto = x;
                
                repeat (scrIRandom(image_xscale))
                {
                    _x += 1;
                    
                    if ((abs(x + (_x * 16)) - other.x) > 64 && (position_meeting(x + (_x * 16), y - 16, o32_dRoad) || position_meeting(x + (_x * 16), y + (image_yscale * 16) + 16, o32_dRoad)))
                        _xto = x + (_x * 16) + 16;
                }
                
                other.destinationX = _xto;
                other.destinationY = y + (image_yscale * 8) + lerp(16, -16, _xto < other.x);
                other.lastRoad = id;
            }
            
            if (image_yscale > image_xscale)
            {
                var _y = 0;
                var _yto = y;
                
                repeat (scrIRandom(image_yscale))
                {
                    _y += 1;
                    
                    if ((abs(y + (_y * 16)) - other.y) > 64 && (position_meeting(x - 16, y + (_y * 16), o32_dRoad) || position_meeting(x + (image_xscale * 16) + 16, y + (_y * 16), o32_dRoad)))
                        _yto = y + (_y * 16) + 16;
                }
                
                other.destinationY = _yto;
                other.destinationX = x + (image_xscale * 8) + lerp(-16, 16, _yto < other.y);
                other.lastRoad = id;
            }
            
            if (id != _lr)
                break;
        }
    }
    
    if (point_distance(x, y, destinationX, destinationY) < 16)
    {
        if (instance_exists(target))
        {
            destinationX = target.x + lengthdir_x(16, faceDir);
            destinationY = target.y + lengthdir_y(16, faceDir);
        }
    }
}

if (instance_exists(target))
{
    destinationX = target.x + lengthdir_x(2, faceDir);
    destinationY = target.y + lengthdir_x(2, faceDir);
    
    if (scrDistanceToObject(target) > 240)
        target = -4;
}
else
{
    target = -4;
    
    if (instance_exists(o32_eGangsterCar) && scrDistanceToObject(o32_eGangsterCar) < 64)
        target = instance_nearest(x, y, o32_eGangsterCar);
}

if (point_distance(x, y, destinationX, destinationY) < 16)
{
    xVel = approach(xVel, 0, 0.1);
    yVel = approach(yVel, 0, 0.1);
}
else
{
    if (destinationX < (x - 3))
        xVel -= 0.08;
    else if (destinationX > (x + 3))
        xVel += 0.08;
    
    if (destinationY < (y - 3))
        yVel -= 0.08;
    else if (destinationY > (y + 3))
        yVel += 0.08;
}

moveDir = point_direction(0, 0, xVel, yVel);
faceDir -= clamp(angle_difference(faceDir, point_direction(x, y, destinationX, destinationY)) * 0.2, -5, 5);
var _maxSpd = 1.5;

if (instance_exists(target))
    _maxSpd = clamp(point_distance(x, y, target.x, target.y) / 16, 3, 6);

if (place_meeting(x, y, o32_dDirt))
    _maxSpd = 1;
else if (place_meeting(x + (xVel * 24), y + (yVel * 24), o32__enemyPar) || place_meeting(x + (xVel * 16), y + (yVel * 16), o32__enemyPar))
    _maxSpd = 0;

xVel = approach(xVel, clamp(xVel, -abs(lengthdir_x(_maxSpd, moveDir)), abs(lengthdir_x(_maxSpd, moveDir))), 0.5);
yVel = approach(yVel, clamp(yVel, -abs(lengthdir_y(_maxSpd, moveDir)), abs(lengthdir_y(_maxSpd, moveDir))), 0.5);
var _spd = point_distance(0, 0, xVel, yVel);

if ((shotCount % 4) == 0 && _spd > 3 && abs(angle_difference(moveDir, faceDir)) > 45)
    instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);

if (!place_meeting(x + xVel, y, oBlockPar))
{
    x += xVel;
}
else
{
    repeat (floor(abs(xVel)))
    {
        if (!place_meeting(x + sign(xVel), y, oBlockPar))
            x += sign(xVel);
        else
            break;
    }
    
    xVel *= -0.5;
}

if (!place_meeting(x, y + yVel, oBlockPar))
{
    y += yVel;
}
else
{
    repeat (floor(abs(yVel)))
    {
        if (!place_meeting(x, y + sign(yVel), oBlockPar))
            y += sign(yVel);
        else
            break;
    }
    
    yVel *= -0.5;
}

image_index = (round((faceDir % 360) / 45) * 2) + ((shotCount div 5) % 2);
shotCount++;

with (instance_place(x, y, o32__enemyPar))
{
    if (object_index == o32_eGangsterCar)
    {
        target = other.id;
        other.xVel = lengthdir_x(1, point_direction(x, y, other.x, other.y));
        other.yVel = lengthdir_y(1, point_direction(x, y, other.x, other.y));
        xVel = lengthdir_x(2, point_direction(other.x, other.y, x, y));
        yVel = lengthdir_y(2, point_direction(other.x, other.y, x, y));
    }
}
