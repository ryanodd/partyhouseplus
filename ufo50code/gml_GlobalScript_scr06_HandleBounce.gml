function scr06_HandleBounce()
{
    var _isPlayer = object_index == o06_zPlayer;
    var _ball = id;
    var _dirPrev = ballDir;
    var _bird = false;
    var _wallcollide = instance_place(x, y, o06__Wall);
    
    if (_wallcollide == -4 && _ball.z == 0)
        _wallcollide = instance_place(x, y, o06_Switch);
    
    if (_wallcollide == -4 && _ball.heightLevel == 0)
        _wallcollide = instance_place(x, y, o06_WallLow);
    
    if (_wallcollide == -4 && _ball.heightLevel == 1)
        _wallcollide = instance_place(x, y, o06_WallHigh);
    
    if (_wallcollide == -4 && (_ball.z == 0 || !_ball.highBounce))
        _wallcollide = instance_place(x, y, o06_Mushroom);
    
    if (_wallcollide == -4 && (_ball.z == 0 || !_ball.highBounce))
        _wallcollide = instance_place(x, y, o06_WallShort);
    
    if (_wallcollide == -4)
        _wallcollide = instance_place(x, y, o06_WaterDroplet);
    
    if (_wallcollide == -4)
        _wallcollide = instance_place(x, y, o06_WallCrack);
    
    if (_wallcollide == -4 && _ball.z == 0)
        _wallcollide = instance_place(x, y, o06_Bush);
    
    _wallcollide = scr06_WallCheck(_wallcollide);
    
    if (_wallcollide != -4 && _ball.ballSpeed > 1.5)
    {
        with (instance_place(x, y, o06_BirdieActivate))
        {
            if (alarm[0] <= 0)
            {
                alarm[0] = activation_delay;
                _bird = true;
            }
        }
    }
    
    if (_bird)
    {
        x -= ballSpeedHorz;
        y -= ballSpeedVert;
        scr06_SetMovement(UnknownEnum.Value_1, 0.25, _dirPrev + 180, false);
        zVel = 2;
    }
    
    if (_wallcollide != -4)
    {
        x = xprevious;
        y = yprevious;
        var _xp = x;
        var _yp = y;
        var _coll = false;
        
        repeat (ceil(ballSpeed) + 1)
        {
            if (!place_meeting(x + lengthdir_x(1, ballDir), y, _wallcollide))
            {
                x += lengthdir_x(1, ballDir);
            }
            else
            {
                _coll = true;
                ballSpeedHorz *= -1;
            }
            
            if (!place_meeting(x, y + lengthdir_y(1, ballDir), _wallcollide))
            {
                y += lengthdir_y(1, ballDir);
            }
            else
            {
                _coll = true;
                ballSpeedVert *= -1;
            }
            
            if (_coll)
                break;
        }
        
        if (_isPlayer && o06__Game.golfBuster && _wallcollide.object_index == o06_WallCrack && place_meeting(x, y, o06_Pit))
            ballSpeed = max(ballSpeed, 2);
        
        if ((ballSpeed < 0.2 && position_meeting((round(x / 16) * 16) + 8, (round(y / 16) * 16) + 8, o06__Slope)) || (position_meeting((round(x / 16) * 16) + 8, (round(y / 16) * 16) + 8, o06_Pit) && z == 0 && _wallcollide.object_index != o06_bCyberGopher))
        {
            ballSpeed = 0;
            ballSpeedHorz = 0;
            ballSpeedVert = 0;
        }
        
        if (abs(angle_difference(ballDir, point_direction(_xp, _yp, _wallcollide.x + (_wallcollide.sprite_width * 0.5), _wallcollide.y + (_wallcollide.sprite_height * 0.5)))) < 90 && (_xp < (_wallcollide.x + 2) || _xp >= ((_wallcollide.x + _wallcollide.sprite_width) - 2)) && (_yp < (_wallcollide.y + 2) || _yp >= ((_wallcollide.y + _wallcollide.sprite_height) - 2)))
        {
            var _cornerbounce = true;
            var _xbouncefrom = lerp(_wallcollide.x + 8, (_wallcollide.x + _wallcollide.sprite_width) - 8, x > (_wallcollide.x + (_wallcollide.sprite_width * 0.5)));
            var _ybouncefrom = lerp(_wallcollide.y + 8, (_wallcollide.y + _wallcollide.sprite_height) - 8, y > (_wallcollide.y + (_wallcollide.sprite_height * 0.5)));
            var _xbouncefrom_check = _xbouncefrom + (sign(_xp - (_wallcollide.x + (_wallcollide.sprite_width * 0.5))) * 16);
            var _ybouncefrom_check = _ybouncefrom;
            
            if (position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06__Wall) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallShort) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallCrack))
            {
                _cornerbounce = false;
            }
            else
            {
                _xbouncefrom_check = _xbouncefrom;
                _ybouncefrom_check = _ybouncefrom + (sign(_yp - (_wallcollide.y + (_wallcollide.sprite_height * 0.5))) * 16);
                
                if (position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06__Wall) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallShort) || position_meeting(_xbouncefrom_check, _ybouncefrom_check, o06_WallCrack))
                    _cornerbounce = false;
            }
            
            if (_cornerbounce)
                scr06_SetMovement(UnknownEnum.Value_1, ballSpeed * 0.8, point_direction(_xbouncefrom, _ybouncefrom, _xp, _yp), false);
            else
                scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, ballSpeedVert, false);
        }
        else
        {
            scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, ballSpeedVert, false);
        }
        
        return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
