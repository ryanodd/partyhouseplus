var _sprite = s06_AimBall;
var _dotCurrent = 0;
drawLaunch = false;

if (!instance_exists(o06_zPlayer))
    exit;

var _aimDir, _in_launch_mode, _xPlayer, _yPlayer, _heightLevel, _powLevelMax, _fric, _waterWalk, _sandWalk, _fricSlope, _fricMult, _powLevel;

with (o06_zPlayer)
{
    _in_launch_mode = launching && scrollLevel > 0;
    _xPlayer = x;
    _yPlayer = y;
    _fric = fric;
    _fricMult = fricMult;
    _fricSlope = fricSlope;
    _aimDir = aimDir;
    _heightLevel = heightLevel;
    _powLevel = powLevel;
    _powLevelMax = powLevelMax;
    _sandWalk = sandWalk;
    _waterWalk = waterWalk;
}

if (_aimDir < 180)
    depth = o06_PlayerBall.depth + 1;
else
    depth = o06_PlayerBall.depth - 1;

if (!_in_launch_mode)
    exit;

drawLaunch = true;
dotCount = 0;
var _x = _xPlayer;
var _y = _yPlayer;
var _z = 0;
var _xp = _x;
var _yp = _y;
var _zp = _z;
var _hl = _heightLevel;
var _zsp = 0;
var _pl = _powLevelMax / 8;
var _incr = 8;

if (launch_mode == 0)
{
    var _canCollide = true;
    var _xsp = lengthdir_x(_pl + 1, _aimDir);
    var _ysp = lengthdir_y(_pl + 1, _aimDir);
    var _xdrawp = _x;
    var _ydrawp = _y;
    var _dp = 0;
    var _len = 1;
    var _dir = _aimDir;
    var _pointCount = 0;
    var _slowdown = 0;
    var _previewdist = floor(_powLevelMax * 0.75);
    
    for (var i = 0; i < _previewdist; i++)
    {
        _slowdown = _fric;
        
        if (!_waterWalk && position_meeting(((_x div 16) * 16) + 8, ((_y div 16) * 16) + 8, o06_Water))
            _slowdown += 0.2;
        
        if (place_meeting(_x, _y, o06_Pit))
            _slowdown += 0.2;
        
        if (place_meeting(_x, _y, o06_RoughGrass))
            _slowdown += 0.05;
        
        if (!_sandWalk && place_meeting(_x, _y, o06_SandTrap))
            _slowdown += 0.1;
        
        if (!(_hl == 1 && place_meeting(_x, _y, o06_Bridge)))
        {
            if (place_meeting(_x, _y, o06__Slope))
            {
                if (place_meeting(_x, _y, o06_SlopeDown))
                    _ysp += _fricSlope;
                
                if (place_meeting(_x, _y, o06_SlopeUp))
                    _ysp -= _fricSlope;
                
                if (place_meeting(_x, _y, o06_SlopeRight))
                    _xsp += _fricSlope;
                
                if (place_meeting(_x, _y, o06_SlopeLeft))
                    _xsp -= _fricSlope;
                
                var _slope = instance_position(_x, _y, o06_SlopeCorner);
                
                if (_slope != -4)
                {
                    var _slope_a = 0;
                    var _slope_b = 1;
                    
                    if (_slope.image_yscale > 1)
                    {
                        if (_y < (_slope.y + ((_slope.x - _x) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
                            _slope_a = sign(_slope.image_xscale);
                        else
                            _slope_b = sign(_slope.image_yscale);
                    }
                    else if (_y > (_slope.y + ((_slope.x - _x) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
                    {
                        _slope_a = sign(_slope.image_xscale);
                    }
                    else
                    {
                        _slope_b = sign(_slope.image_yscale);
                    }
                    
                    _xsp += (_slope_a * _fricSlope);
                    _ysp += (_slope_b * _fricSlope);
                }
            }
            
            if (_hl == 0 && place_meeting(_x, _y, o06_MoveToHigh) && !place_meeting(_x, _y, o06_MoveToLow) && !place_meeting(_x, _y, o06_WallLow))
                _hl = 1;
        }
        else if (_hl == 1 && !place_meeting(_x, _y, o06_MoveToHigh) && !place_meeting(_x, _y, o06_MoveToLow) && !place_meeting(_x, _y, o06_Bridge) && !place_meeting(_x, _y, o06__Slope) && !position_meeting(_x, _y, o06_WallLow))
        {
            _hl = 0;
        }
        
        _len = point_distance(_x, _y, _x + _xsp, _y + _ysp) * _fricMult;
        
        if (_xsp != 0 && _ysp != 0)
            _dir = round(point_direction(_x, _y, _x + _xsp, _y + _ysp));
        
        _xsp = lengthdir_x(max(0, _len - _slowdown), _dir);
        _ysp = lengthdir_y(max(0, _len - _slowdown), _dir);
        
        if (_z != 0)
            _zsp -= 0.1;
        
        _z = max(0, _z + _zsp);
        var _yoff = 0;
        var _xx = _x + sign(_xsp);
        var _yy = _y + sign(_ysp);
        var _wallcollide = instance_place(_xx, _yy, o06__Wall);
        
        if (_canCollide)
        {
            if (_wallcollide == -4 && _z == 0)
                _wallcollide = instance_place(_xx, _yy, o06_WallShort);
            
            if (_wallcollide == -4 && _z == 0)
                _wallcollide = instance_place(_xx, _yy, o06_Mushroom);
            
            if (_wallcollide == -4 && _hl == 0)
                _wallcollide = instance_place(_xx, _yy, o06_WallLow);
            
            if (_wallcollide == -4 && _hl == 1)
                _wallcollide = instance_place(_xx, _yy, o06_WallHigh);
        }
        else if (_wallcollide != -4)
        {
            _xx = _xdrawp + lengthdir_x(_incr, _dir);
            _yy = _ydrawp + lengthdir_y(_incr, _dir);
            var _dot = dots[_dotCurrent];
            
            with (_dot)
            {
                x = _xx;
                y = _yy;
                z = _z;
                height = _hl;
                sprite = _sprite;
                frame = 1;
            }
            
            _dotCurrent++;
            break;
        }
        
        if (_wallcollide != -4)
        {
            if (_wallcollide.object_index == o06_Mushroom)
            {
                _dir = point_direction(_wallcollide.x + 16, _wallcollide.y + 16, _x, _y);
                _xsp = lengthdir_x(max(0, _len * 1.2), _dir);
                _ysp = lengthdir_y(max(0, _len * 1.2), _dir);
                _xdrawp = _x;
                _ydrawp = _y;
                _dp = 0;
                _wallcollide = -4;
                var _dot = dots[_dotCurrent];
                
                with (_dot)
                {
                    x = _x;
                    y = _y;
                    z = _z;
                    sprite = _sprite;
                    frame = 1;
                    height = _hl;
                }
                
                _dotCurrent++;
                
                if (_dotCurrent == DOT_COUNT_MAX)
                    break;
            }
        }
        
        if (_wallcollide != -4)
        {
            _x = _xp;
            _y = _yp;
            var _coll = 1;
            var _xsp_sign = sign(_xsp);
            var _repeats = ceil(abs(_xsp) + _coll);
            
            repeat (_repeats)
            {
                if (!place_meeting(_x + _xsp_sign, _y + _yoff, o06__Wall) && !place_meeting(_x + _xsp_sign, _y + _yoff, o06_WallShort) && !(_heightLevel == 0 && place_meeting(_x + _xsp_sign, _y + _yoff, o06_WallLow)) && !(_heightLevel == 1 && place_meeting(_x + _xsp_sign, _y + _yoff, o06_WallHigh)))
                {
                    _x += _xsp_sign;
                }
                else
                {
                    _xsp *= -1;
                    _coll = 0;
                    break;
                }
            }
            
            var _ysp_sign = sign(_ysp);
            _repeats = ceil(abs(_ysp) + _coll);
            
            repeat (_repeats)
            {
                if (!place_meeting(_x, _y + _ysp_sign + _yoff, o06__Wall) && !place_meeting(_x, _y + _ysp_sign + _yoff, o06_WallShort) && !(_heightLevel == 0 && place_meeting(_x, _y + _ysp_sign + _yoff, o06_WallLow)) && !(_heightLevel == 1 && place_meeting(_x, _y + _ysp_sign + _yoff, o06_WallHigh)))
                {
                    _y += _ysp_sign;
                }
                else
                {
                    _ysp *= -1;
                    _coll = 0;
                    break;
                }
            }
            
            if (point_distance(_x, _y, _xdrawp, _ydrawp) > _incr)
            {
                _xx = _xdrawp + lengthdir_x(_incr, _dir);
                _yy = _ydrawp + lengthdir_y(_incr, _dir);
                var _frameSet;
                
                if (_pointCount < ((_powLevel / _powLevelMax) * 10))
                    _frameSet = 1 + (round(_powLevel) == _powLevelMax);
                else
                    _frameSet = 0;
                
                _dot = dots[_dotCurrent];
                
                with (_dot)
                {
                    x = _xx;
                    y = _yy;
                    z = _z;
                    height = _hl;
                    sprite = _sprite;
                    frame = _frameSet;
                }
                
                _dotCurrent++;
                
                if (_dotCurrent == DOT_COUNT_MAX)
                    break;
            }
            
            if (abs(angle_difference(_dir, point_direction(_xp, _yp, _wallcollide.x + (_wallcollide.sprite_width * 0.5), _wallcollide.y + (_wallcollide.sprite_height * 0.5)))) < 90 && (_xp < (_wallcollide.x + 2) || _xp >= ((_wallcollide.x + _wallcollide.sprite_width) - 2)) && (_yp < (_wallcollide.y + 2) || _yp >= ((_wallcollide.y + _wallcollide.sprite_height) - 2)))
            {
                var _ok = true;
                var _xbouncefrom = lerp(_wallcollide.x + 8, (_wallcollide.x + _wallcollide.sprite_width) - 8, _xPlayer > (_wallcollide.x + (_wallcollide.sprite_width * 0.5)));
                var _ybouncefrom = lerp(_wallcollide.y + 8, (_wallcollide.y + _wallcollide.sprite_height) - 8, _yPlayer > (_wallcollide.y + (_wallcollide.sprite_height * 0.5)));
                var _xbouncefrom_check = _xbouncefrom + (sign(_xp - (_wallcollide.x + (_wallcollide.sprite_width * 0.5))) * 16);
                var _ybouncefrom_check = _ybouncefrom;
                
                if (position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06__Wall) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallShort) || (_heightLevel == 0 && position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallLow)) || (_heightLevel == 1 && position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallHigh)))
                {
                    _ok = false;
                }
                else
                {
                    _xbouncefrom_check = _xbouncefrom;
                    _ybouncefrom_check = _ybouncefrom + (sign(_yp - (_wallcollide.y + (_wallcollide.sprite_height * 0.5))) * 16);
                    
                    if (position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06__Wall) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallShort) || (_heightLevel == 0 && position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallLow)) || (_heightLevel == 1 && position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallHigh)))
                        _ok = false;
                }
                
                if (_ok)
                {
                    _dir = point_direction(_xbouncefrom, _ybouncefrom, _xp, _yp);
                    _xsp = lengthdir_x(max(0, _len), _dir);
                    _ysp = lengthdir_y(max(0, _len), _dir);
                }
            }
            
            _dir = point_direction(0, 0, _xsp, _ysp);
            _xdrawp = _x;
            _ydrawp = _y;
            _dp = 0;
            _pointCount++;
            var _dot = dots[_dotCurrent];
            
            with (_dot)
            {
                x = _x;
                y = _y;
                z = _z;
                height = _hl;
                sprite = _sprite;
                frame = 1;
            }
            
            _dotCurrent++;
            
            if (_dotCurrent == DOT_COUNT_MAX)
                break;
        }
        
        if (_len <= 0.05)
            break;
        
        _dp += point_distance(_x, _y, _xdrawp, _ydrawp);
        
        if (((_dp > _incr && _len > 0) || _len <= 0.05) && _pointCount < 10)
        {
            _xx = _xdrawp + lengthdir_x(_incr, _dir);
            _yy = _ydrawp + lengthdir_y(_incr, _dir);
            
            if (_hl == 1)
            {
                var _to_low = instance_place(_xx, _yy, o06_MoveToLow);
                
                if (_to_low != -4)
                {
                    var _h = _to_low.fallHeight;
                    
                    if (!position_meeting(_xx, _yy, o06_Bridge) && !position_meeting(_xx, _yy, o06_WallLow) && !position_meeting(_xx, _yy + _h, o06_WallLow) && !position_meeting(_xx, _yy, o06_MoveToHigh))
                    {
                        _ydrawp += _h;
                        _yp += _h;
                        _yy += _h;
                        _z += _h;
                        _zp = _z;
                        _hl = 0;
                        _canCollide = false;
                    }
                }
            }
            
            _xdrawp = _xx;
            _ydrawp = _yy;
            _dp -= _incr;
            var _frameSet;
            
            if (_pointCount < ((_powLevel / _powLevelMax) * 10))
                _frameSet = 1 + (round(_powLevel) == _powLevelMax);
            else
                _frameSet = 0;
            
            var _dot = dots[_dotCurrent];
            
            with (_dot)
            {
                x = _xx;
                y = _yy;
                z = _z;
                height = _hl;
                sprite = _sprite;
                frame = _frameSet;
            }
            
            _pointCount++;
            _dotCurrent++;
            
            if (_dotCurrent == DOT_COUNT_MAX)
                break;
        }
        
        if (_pointCount > 9)
            break;
        
        _xp = _x;
        _yp = _y;
        _x += _xsp;
        _y += _ysp;
    }
}
else
{
    var _pd = 0;
    
    if (position_meeting(_xPlayer, _yPlayer, o06_SandTrap))
        _pl = max(0.6, (_powLevel / 8) * 0.3);
    else
        _pl = max(0.8, (_powLevel / 8) * 0.4);
    
    _zsp = 2.5;
    
    repeat (100)
    {
        _xp = _x;
        _yp = _y;
        _zp = _z;
        _x += lengthdir_x(_pl, _aimDir);
        _y += lengthdir_y(_pl, _aimDir);
        _pd += point_distance(_x, _y + _z, _xp, _yp + _zp);
        _zsp -= 0.1;
        _z = max(_z + _zsp, 0);
        
        if (_z == 0 || round(_pd) > _incr)
        {
            _pd = 0;
            var _dot = dots[_dotCurrent];
            
            with (_dot)
            {
                x = _x;
                y = _y;
                z = _z;
                height = _hl;
                sprite = _sprite;
                frame = 0;
            }
            
            if (_z == 0)
            {
                if (position_meeting(_x, _y, o06_Pit) || position_meeting(_x, _y, o06__Wall))
                {
                    _dot.sprite = s06_UISlopeArrows;
                    _dot.frame = 11;
                    _dot.x -= 8;
                    _dot.y -= 8;
                }
                else
                {
                    _dot.sprite = _sprite;
                    _dot.frame = 3;
                }
            }
            
            _dotCurrent++;
            
            if (_dotCurrent == DOT_COUNT_MAX)
                break;
        }
        
        if (_z <= 0)
            break;
    }
}

dotCount = _dotCurrent;
