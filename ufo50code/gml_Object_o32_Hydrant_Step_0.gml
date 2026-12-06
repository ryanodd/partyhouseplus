if (state != STATE_SPEWING)
    exit;

spewTime++;

with (oPlayer)
{
    if (zHeight == groundLevel && point_distance(x, y, other.x, other.y) < 80 && (abs(x - other.x) < 16 || abs(y - other.y) < 16))
    {
        var _d = point_direction(other.x, other.y, x, y);
        _d = scrQuantize(_d, 90);
        var _xNudge = lengthdir_x(1, _d);
        var _yNudge = lengthdir_y(1, _d);
        scrMovX(_xNudge);
        scrMovY(_yNudge);
        
        if ((other.spewTime % 4) == 0)
        {
            var _l = scrRandom(0.9);
            var _x = round(lerp(other.x, x, _l));
            var _y = round(lerp(other.y, y, _l));
            var _fx = scrFX(s32_WaveCrash_B, 0.2, _x, _y);
            
            with (_fx)
            {
                speed = scrChoose(4, 5);
                direction = _d;
                friction = 0.5;
                image_angle = direction;
            }
        }
        else if ((other.spewTime % 4) == 2)
        {
            var _l = scrRandomRange(0.7, 0.9);
            var _x = round(lerp(other.x, x, _l));
            var _y = round(lerp(other.y, y, _l));
            var _fx = scrFX(s32_WaveCrash_C, 1/3, _x, _y);
            
            with (_fx)
            {
                speed = scrChoose(4, 5);
                direction = _d;
                friction = 0.5;
                image_angle = direction;
            }
        }
    }
    else if ((other.spewTime % 5) == 0 && scrIRandom(100) < 80 && point_distance(x, y, other.x, other.y) < 128)
    {
        var _d = scrChoose(0, 90, 180, 270);
        var _x = other.x + lengthdir_x(8, _d);
        var _y = other.y + lengthdir_y(8, _d);
        var _fx = scrFX(s32_WaveCrash_D, 0.2, _x, _y);
        
        with (_fx)
        {
            speed = scrChoose(4, 5);
            direction = _d;
            image_angle = direction;
            friction = 0.5;
        }
    }
}

if ((spewTime % 10) == 0 && scrIRandom(100) == 2 && !collision_circle(x, y, 96, o32_Slime, false, false))
{
    var _dist = scrIRandomRange(2, 6);
    var _dir = scrChoose(0, 90, 180, 270) + scrIRandomRange(-20, 20);
    
    repeat (_dist)
    {
        var _x = scrQuantize(x + lengthdir_x(_dist * 16, _dir), 16);
        var _y = scrQuantize(y + lengthdir_y(_dist * 16, _dir), 16);
        
        if (!position_meeting(_x + 8, _y + 8, oBlockPar))
        {
            var _slime = instance_create(_x, _y, o32_Slime);
            _slime.t = _dist * 16;
            _slime.image_index = 6;
        }
        
        _dist--;
    }
}
