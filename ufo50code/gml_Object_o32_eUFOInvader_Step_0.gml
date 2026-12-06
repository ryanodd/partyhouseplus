if (!scrOnScreenEx(96))
    instance_destroy();

rattle *= -0.5;
flashing = 0;

if (position_meeting(x, y, oBlockPar) && position_meeting(x, y - 16, oBlockPar))
    zGround = approach(zGround, 32, 8);
else if (position_meeting(x, y, o32_dWaterWay))
    zGround = -32;
else
    zGround = approach(zGround, 0, 8);

zHeight = 48 + lengthdir_x(4, (stateTime / 100) * 1080);
depth = -zHeight;
var _tt = -4;

if (target == -4)
{
    if ((stateTime % 20) == 19 || (o32_Mas.generalTimer % 4000) > 3000)
        _tt = scrChoose(-4, o32_Player);
    
    if (_tt == -4 && scrOnScreenEx(8))
    {
        with (o32__enemyPar)
        {
            if (scrOnScreenEx(-16))
            {
                if (object_index != o32_eUFOInvader && object_index != o32_eUFOInvaderSmall)
                {
                    if (_tt == -4)
                    {
                        if (point_distance(other.x, other.y, x, y) <= 256)
                            _tt = id;
                    }
                    else if (point_distance(other.x, other.y, x, y) < point_distance(other.x, other.y, _tt.x, _tt.y))
                    {
                        _tt = id;
                    }
                }
            }
        }
    }
}

if (target == -4)
    target = _tt;

stateTime--;

if (instance_exists(target) && (o32_Mas.generalTimer % 1000) < 600)
{
    if (stateTime <= 0)
    {
        if (target.object_index == o32_Player)
        {
            if (speed == 0)
            {
                speed = 4;
                direction = point_direction(x, y, target.x, target.y) + (scrIRandomRange(10, 45) * target.turn);
            }
            else if (speed == 0)
            {
                speed = 4;
                direction = point_direction(x, y, target.x, target.y) + (scrIRandomRange(10, 45) * scrChoose(-1, 1));
            }
            else
            {
                speed = 0;
            }
        }
        
        stateTime = 100;
    }
    else if ((stateTime % 10) == 0 && stateTime > 50)
    {
        with (instance_create(x, y, o32_GeneralObject))
        {
            with (o32_Mas)
                scrSfx(soundEnemyShot, 30);
            
            speedChange = -0.5;
            doesStun = true;
            hitPlayer = true;
            hitEnemies = true;
            zSpeed = -2;
            zHeight = other.zHeight;
            destOnGround = true;
            destOnWall = false;
            shadow = 0;
            var _hsp = (other.target.x - other.target.xprevious) * (zHeight * 0.5);
            
            if (abs(_hsp) < 1.5)
                _hsp *= (_hsp - 0.5);
            
            var _vsp = (other.target.y - other.target.yprevious) * (zHeight * 0.5);
            
            if (abs(_vsp) < 1.5)
                _vsp *= (_vsp - 0.5);
            
            if (other.target.object_index == o32_Player)
            {
            }
            
            direction = point_direction(x, y, other.target.x + _hsp, other.target.y + _vsp) + scrRandomRange(-10, 10);
            hitspot_x = other.target.x + _hsp + scrIRandomRange(-16, 16);
            hitspot_y = other.target.y + _vsp + scrIRandomRange(-16, 16);
        }
    }
    
    if (point_distance(x, y, target.x, target.y) <= 96 && stateTime < 20)
    {
        speed = 0;
    }
    else if (point_distance(x, y, target.x, target.y) > 120 && stateTime < 80)
    {
        speed = 4;
        direction = point_direction(x, y, target.x, target.y) + scrIRandomRange(10, 45);
    }
}
else
{
    if (!instance_exists(target))
        target = -4;
    
    if (speed == 0)
    {
        speed = 4;
        direction = scrRandom(360);
    }
}
