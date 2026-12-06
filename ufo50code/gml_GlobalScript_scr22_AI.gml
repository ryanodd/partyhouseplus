function scr22_AI()
{
    var xview = camera_get_view_x(view_get_camera(0));
    var yview = camera_get_view_y(view_get_camera(0));
    var width = 384;
    var height = 216;
    var centerX = xview + HALF_COURT_X;
    var centerY = yview + HALF_COURT_Y;
    
    if (state == STATE_BALL_DEADLOCK)
    {
        if (resist < (5 + aiLevel + scrChoose(0, 0, 0, 0, 0, 1, 2)) && alarm[1] < (5 + aiLevel) && (scrIRandom(10) < (aiLevel * 0.5) || alarm[1] == 1))
            fire1pressed = scrChoose(false, true, true);
        else
            fire1pressed = false;
        
        exit;
    }
    
    holdUp = false;
    holdDown = false;
    holdLeft = scrChoose(holdLeft, holdLeft, holdLeft, false);
    holdRight = scrChoose(holdRight, holdRight, holdRight, false);
    pressUp = false;
    pressDown = false;
    pressLeft = false;
    pressRight = false;
    fire2 = false;
    fire1pressed = false;
    fire2pressed = false;
    fire1released = false;
    fire2released = false;
    
    if (state != STATE_ACTIVE)
        exit;
    
    var _ball = instance_nearest(x, y, o22_Ball);
    
    if (!verify(_ball))
        exit;
    
    var _balldir = _ball.direction;
    var _angleto = abs(angle_difference(_balldir, point_direction(_ball.x, _ball.y, x, y)));
    var _distto = point_distance(_ball.x, _ball.y, x, y);
    var _ballOnMySide = false;
    
    if (faceDir == LEFT && _ball.x > centerX)
        _ballOnMySide = true;
    
    if (faceDir == RIGHT && _ball.x < centerX)
        _ballOnMySide = true;
    
    var _ballTowardsOurSide = false;
    
    if (faceDir == LEFT && abs(angle_difference(_ball.direction, 0) < 90))
        _ballTowardsOurSide = true;
    
    if (faceDir == RIGHT && abs(angle_difference(_ball.direction, 180) < 90))
        _ballTowardsOurSide = true;
    
    var _ballInRange = false;
    
    if (faceDir == LEFT && _ball.x > (xview + LEFT_LINE_X))
        _ballInRange = true;
    
    if (faceDir == RIGHT && _ball.x < (xview + RIGHT_LINE_X))
        _ballInRange = true;
    
    var _ballInAir = _ball.z > 16;
    
    with (o22_BallFuture)
    {
        if (owner == other.id)
        {
            if ((y >= centerY && other.AIZone == 1) || (y < centerY && other.AIZone == -1) || other.AIZone == 0)
            {
                if (abs(x - other.x) < 56)
                {
                    if (point_distance(x, y, other.targetX, other.targetY) > 32)
                        other.targetX = x;
                    
                    if (abs(y - other.targetY) > 8)
                        other.targetY = y;
                    
                    if (abs((x - other.x) < 32))
                        instance_destroy();
                }
            }
        }
    }
    
    var _doubles = o22_Game.numPlayers == 4;
    var _ally = -4;
    var _opposition = -4;
    var _d = 1000;
    
    with (o22__Player)
    {
        if (id != other.id)
        {
            if (team == other.team)
            {
                _ally = id;
            }
            else if (abs(y - other.y) < _d)
            {
                _opposition = id;
                _d = abs(y - other.y);
            }
        }
    }
    
    with (_ally)
    {
        if (y > other.y)
        {
            other.AIZone = -1;
            AIZone = 1;
        }
    }
    
    if (slashing)
        exit;
    
    xVel = 0;
    var _targetInRange = false;
    
    if (faceDir == LEFT && targetX > (xview + LEFT_LINE_X))
        _targetInRange = true;
    
    if (faceDir == RIGHT && targetX < (xview + RIGHT_LINE_X))
        _targetInRange = true;
    
    if ((abs(_ball.x - x) < 96 && _targetInRange) || (_ball.speed < 1 && _ballOnMySide))
    {
        if ((abs(_ball.x - x) < 64 && abs(_angleto) < 90) || (_ball.speed < 1 && _ballOnMySide))
        {
            targetX = _ball.x;
            targetY = _ball.y;
            
            if (_ballInAir)
                targetX -= (faceDir * 16);
        }
        
        if (_ballTowardsOurSide)
        {
            if (AIZone == 0)
                _targetInZone = true;
            else if (sign(targetY - centerY) == AIZone)
                _targetInZone = true;
            else if (sign(targetY - centerY) == 0)
                _targetInZone = true;
            else
                _targetInZone = false;
            
            if (_targetInZone)
            {
                if ((targetX - (faceDir * sprite_get_width(sprSlash) * 0.5)) < (x - 4))
                {
                    holdRight = false;
                    holdLeft = true;
                }
                else if ((targetX - (faceDir * sprite_get_width(sprSlash) * 0.5)) > (x + 4))
                {
                    holdRight = true;
                    holdLeft = false;
                }
            }
        }
    }
    else
    {
        if (scrIRandomRange(1, 120) == 1)
            aiForward = scrChoose(-1, 0, 0, 0, 0, 1, 1, 2);
        
        _defaultX = xview + startX[team] + (faceDir * aiForward * 48);
        
        if (abs(_defaultX - x) >= speedMax)
        {
            if ((x - 8) > _defaultX)
            {
                holdLeft = true;
                holdRight = false;
            }
            else if ((x + 8) < _defaultX)
            {
                holdRight = true;
                holdLeft = false;
            }
        }
    }
    
    if (AIZone == 0)
        _targetInZone = true;
    else if (sign(targetY - centerY) == AIZone)
        _targetInZone = true;
    else if (sign(targetY - centerY) == 0)
        _targetInZone = true;
    else
        _targetInZone = false;
    
    if ((abs(_angleto) < 60 || abs(targetX - x) < 96) && (_ball.speed >= 1 || _ballOnMySide || (_ball.speed < 1 && _ballInRange)) && _targetInZone)
    {
        if (dodgeType == 1)
        {
            if (abs(targetY - y) <= 64 && rollTimer == 0 && abs(_ball.x - x) < 16)
            {
                if (targetY < (y - 2))
                    holdUp = true;
                else if (targetY > (y + 2))
                    holdDown = true;
                
                fire2pressed = true;
            }
            else if (targetY < (y - 2))
            {
                holdUp = true;
            }
            else if (targetY > (y + 2))
            {
                holdDown = true;
            }
        }
        else if (abs(targetY - y) > 64 && rollTimer == 0)
        {
            if (targetY < y)
                holdUp = true;
            else if (targetY > y)
                holdDown = true;
            
            fire2pressed = true;
        }
        else if (targetY < (y - 8))
        {
            holdUp = true;
        }
        else if (targetY > (y + 8))
        {
            holdDown = true;
        }
        
        if (abs(targetY - y) < 16)
        {
            if (num == 1)
                _range = 8;
            else if (num == 4)
                _range = -6;
            else
                _range = 16;
            
            if (sign(_ball.x - x) == faceDir && abs(_ball.x - x) < (_range + sprite_get_width(sprSlash)) && abs(_ball.y - y) < (sprite_get_height(sprSlash) * 0.25) && (abs(_angleto) < 90 || _ball.speed < (3 * global.g22_speed)) && _ball.z <= 16)
            {
                if (_ball.stopped == 0)
                {
                    if (!fire1)
                    {
                        fire1pressed = true;
                        
                        if (scrIRandomRange(1, 6) < ammo)
                            fire1 = true;
                    }
                    else
                    {
                        fire1 = false;
                    }
                    
                    if (abs(_opposition.y - y) < 32)
                    {
                        holdUp = scrChoose(false, true);
                        holdDown = !holdUp;
                    }
                    
                    if (faceDir == LEFT)
                    {
                        if (scrIRandomRange(1, 50) == 1)
                        {
                            holdRight = true;
                            holdLeft = false;
                            holdUp = false;
                            holdDown = false;
                        }
                        else if (scrIRandomRange(1, 2) == 1)
                        {
                            holdLeft = true;
                            holdRight = false;
                        }
                        else
                        {
                            holdLeft = false;
                            holdRight = false;
                        }
                    }
                    else if (scrIRandomRange(1, 50) == 1)
                    {
                        holdLeft = true;
                        holdRight = false;
                        holdUp = false;
                        holdDown = false;
                    }
                    else if (scrIRandomRange(1, 2) == 1)
                    {
                        holdRight = true;
                        holdLeft = false;
                    }
                    else
                    {
                        holdLeft = false;
                        holdRight = false;
                    }
                }
            }
        }
    }
    else
    {
        _defaultY = centerY + (AIZone * 32);
        
        if (abs(y - _defaultY) < speedMax)
        {
            holdUp = false;
            holdDown = false;
        }
        else if (y > _defaultY)
        {
            holdUp = true;
        }
        else if (y < _defaultY)
        {
            holdDown = true;
        }
    }
    
    if (!fire1 && !fire1pressed && chargeCount < chargeCountMax)
    {
        if (scrIRandomRange(-2, 10) <= aiLevel)
            fire1pressed = place_meeting(x + (16 * faceDir), y, o22_iKunai) || place_meeting(x + (16 * faceDir), y, o22_iShuriken) || place_meeting(x + (16 * faceDir), y, o22_iCaltrop);
    }
    
    if (chargeCount == 0 && ammo > 0 && rollTimer == 0 && ammoUseDelay == 0)
    {
        var _dothrow = false;
        
        switch (num)
        {
            case 0:
                if (scrIRandom(800) <= (ammo * ammo))
                    _dothrow = true;
                
                break;
            
            case 1:
                if (scrIRandom(180) <= (ammo * ammo) && abs(_ball.y - y) > 64)
                    _dothrow = true;
                
                break;
            
            case 2:
                if (scrIRandom(75) <= (ammo * ammo) && _distto < 140 && _distto > 32 && abs(_angleto) > 20 && sign(_ball.x - x) == faceDir && _ball.hitDir != faceDir && _ballInRange && (_ball.speed > (2 * global.g22_speed) || _ball.spin > 0))
                    _dothrow = true;
                
                break;
            
            case 3:
                if (scrIRandom(200) <= (ammo * ammo) && abs(_ball.y - y) < 32 && _distto < 72 && abs(_angleto) < 90)
                    _dothrow = true;
                
                break;
            
            case 4:
                if (scrIRandom(400) <= (ammo * ammo))
                {
                    if (abs(_ball.y - y) < 16)
                    {
                        _dothrow = true;
                    }
                    else
                    {
                        with (o22__Player)
                        {
                            if (team != other.team && abs(y - other.y) < 16)
                                _dothrow = true;
                        }
                    }
                }
                
                break;
            
            case 5:
                if (scrIRandom(800) <= (ammo * ammo))
                {
                    if (abs(_ball.y - y) < 32 && _distto > 96)
                    {
                        _dothrow = true;
                    }
                    else
                    {
                        with (o22__Player)
                        {
                            if (team != other.team && abs(y - other.y) < 32)
                                _dothrow = true;
                        }
                    }
                }
                
                break;
        }
        
        if (_dothrow)
        {
            fire2pressed = false;
            fire1pressed = true;
            fire1 = true;
            fire2 = true;
            ammoUseDelay = 120;
            ammoUseDelay = round(ammoUseDelay * global.g22_speedR);
        }
    }
    else if (ammoUseDelay)
    {
        ammoUseDelay--;
    }
}
