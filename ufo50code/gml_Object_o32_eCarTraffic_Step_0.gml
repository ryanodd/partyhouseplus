if (!init)
{
    if ((dir % 180) == 0)
    {
        type = TYPE_HORIZONTAL;
        sprite_index = s32_eCarH;
    }
    else
    {
        type = TYPE_VERTICAL;
        sprite_index = s32_eCarV;
    }
    
    visible = true;
    init = true;
}

var _brake = BRAKE_NONE;
var _enemy = instance_place(x, y, o32__enemyPar);

if (instance_exists(_enemy))
{
    if (_enemy.zHeight == zHeight)
    {
        if (_enemy.object_index == o32_eCarTraffic)
        {
            with (_enemy)
                instance_destroy();
        }
        
        event_user(0);
        exit;
    }
}

xx = scrWrap(xx, 5120);
yy = scrWrap(yy, 5120);
var _xDir = lengthdir_x(1, dir);
var _yDir = lengthdir_y(1, dir);
xx += (_xDir * spd);
yy += (_yDir * spd);

if (type == TYPE_HORIZONTAL)
{
    x = round(xx);
    y = round(yy + dodgeOffset);
}

if (type == TYPE_VERTICAL)
{
    x = round(xx + dodgeOffset);
    y = round(yy);
}

var _xCheck = x + (16 * _xDir);
var _yCheck = y + (16 * _yDir);
var _road = instance_position(_xCheck, _yCheck, o32_dRoad);

if (!instance_exists(_road))
{
    if (spd != 0)
        spd = approach(spd, 0, BRAKE_HARD);
    
    if (dodgeOffset != 0)
        dodgeOffset = approach(dodgeOffset, 0, 0.5);
    
    if (spd == 0 && dodgeOffset == 0)
    {
        if (type == TYPE_VERTICAL)
        {
            if (!flip)
            {
                if (dir == 90)
                    xRoadRef -= 32;
                else
                    xRoadRef += 32;
                
                flip = true;
            }
            
            if (x != xRoadRef)
            {
                xx = approach(xx, xRoadRef, 2);
            }
            else
            {
                dir = (dir + 180) % 360;
                flip = false;
            }
        }
        
        if (type == TYPE_HORIZONTAL)
        {
            if (!flip)
            {
                if (dir == 0)
                    yRoadRef -= 32;
                else
                    yRoadRef += 32;
                
                flip = true;
            }
            
            if (y != yRoadRef)
            {
                yy = approach(yy, yRoadRef, 2);
            }
            else
            {
                dir = (dir + 180) % 360;
                flip = false;
            }
        }
    }
    
    exit;
}

_xCheck = x + (80 * _xDir);
_yCheck = y + (80 * _yDir);
var _xWidth = 0;
var _yWidth = 0;

if (type == TYPE_HORIZONTAL)
    _yWidth = 24;
else
    _xWidth = 24;

var _playerCar = collision_rectangle(x - _xWidth, y - _yWidth, _xCheck + _xWidth, _yCheck + _yWidth, oPlayer, false, false);

if (instance_exists(_playerCar))
{
    var _dodgeSpd = abs(_playerCar.dSpeed) * (spd / maxspd) * 0.1;
    
    if (type == TYPE_HORIZONTAL)
    {
        if (_playerCar.y < y)
            dodgeOffset = approach(dodgeOffset, 12, _dodgeSpd);
        else
            dodgeOffset = approach(dodgeOffset, -12, _dodgeSpd);
    }
    
    if (type == TYPE_VERTICAL)
    {
        if (_playerCar.x < x)
            dodgeOffset = approach(dodgeOffset, 12, _dodgeSpd);
        else
            dodgeOffset = approach(dodgeOffset, -12, _dodgeSpd);
    }
    
    if (abs(_playerCar.dSpeed) >= 1)
        _brake = max(_brake, BRAKE_SOFT);
}
else
{
    dodgeOffset = approach(dodgeOffset, 0, 0.05);
}

_xCheck = x + (24 * _xDir);
_yCheck = y + (24 * _yDir);
var _x1 = _xCheck - 12;
var _y1 = _yCheck - 12;
var _x2 = _xCheck + 12;
var _y2 = _yCheck + 12;
var _otherCar = collision_rectangle(_x1, _y1, _x2, _y2, o32_eCarTraffic, false, false);

if (instance_exists(_otherCar))
{
    maxspd = min(maxspd, _otherCar.maxspd);
    _brake = max(_brake, BRAKE_MED);
}

_playerCar = collision_rectangle(_x1, _y1, _x2, _y2, oPlayer, false, false);

if (instance_exists(_playerCar))
    _brake = max(_brake, BRAKE_MED);

if (_brake != BRAKE_NONE)
    spd = approach(spd, 0, _brake);
else
    spd = approach(spd, maxspd, 0.1);
