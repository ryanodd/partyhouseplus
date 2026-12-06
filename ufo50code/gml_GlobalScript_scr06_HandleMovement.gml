function scr06_HandleMovement()
{
    var _ball = id;
    var _isPlayer = object_index == o06_zPlayer;
    
    if (heightLevel == 0 && position_meeting(x, y, o06_MoveToHigh))
    {
        if (!place_meeting(x, y, o06_WallHigh) && !(place_meeting(x, y, o06_WallLow) && place_meeting(x, y, o06_MoveToLow)))
            scr06_MoveToHeightLevel(1);
    }
    else if (heightLevel == 0 && place_meeting(x, y, o06_Bridge))
    {
        if (z > instance_place(x, y, o06_Bridge).bridgeHeight && zVel > 0)
            zVel = max(zVel - 0.5, 0);
    }
    else if (heightLevel == 1 && position_meeting(x, y, o06_MoveToLow) && (z == 0 || zVel < 0))
    {
        if (!place_meeting(x, y, o06_Bridge) && !place_meeting(x, y, o06_MoveToHigh))
        {
            var _fallheight = instance_position(x, y, o06_MoveToLow).fallHeight;
            
            if (!place_meeting(x, y + _fallheight, o06_WallLow) && !place_meeting(x, y + _fallheight, o06__Wall))
            {
                if (z < (_fallheight / 2))
                {
                    y += _fallheight;
                    z += _fallheight;
                }
                
                if (_fallheight > 0 && z == 0)
                    ballSpeed *= 0.5;
                
                scr06_MoveToHeightLevel(0);
            }
            else if (!place_meeting(x, y, o06_WallLow) && !place_meeting(x, y, o06__Wall))
            {
                scr06_MoveToHeightLevel(0);
            }
        }
    }
    
    ballSpeedHorz = lengthdir_x(ballSpeed, ballDir);
    ballSpeedVert = lengthdir_y(ballSpeed, ballDir);
    ballSpeed = point_distance(0, 0, ballSpeedHorz, ballSpeedVert);
    x += ballSpeedHorz;
    y += ballSpeedVert;
    var _hasBounced = false;
    
    if (ceil(abs(ballSpeed)) > 0)
        _hasBounced = scr06_HandleBounce();
    
    if (_hasBounced && _isPlayer)
    {
        with (o06_eMosquito)
        {
            if (latchOn == other.id)
            {
                scrSfx(sfx_bonk06, 19);
                latchCount -= 1;
                wobble = 20;
                o06__Game.golfStrokes = max(o06__Game.golfStrokes - 1, 0);
                
                if (latchCount <= 0)
                {
                    playerCollide = false;
                    isHurt = 2;
                    zVel = 5;
                    mySpd = 3;
                    myDir = scrRandom(360);
                    latchOn = -4;
                    latchCount = 3;
                }
            }
        }
    }
    
    var _tile_x = (floor(x / 16) * 16) + 8;
    var _tile_y = (floor(y / 16) * 16) + 8;
    var _noBridge = heightLevel == 0 || !place_meeting(x, y, o06_Bridge);
    
    if (z == 0 && _noBridge && !_hasBounced)
    {
        var _slopeunder = instance_place(x, y, o06__Slope);
        var _slope = -4;
        var _vSlope = 0;
        var _hSlope = 0;
        
        if (_slopeunder != -4)
        {
            _slope = instance_place(x, y, o06_SlopeLeft);
            
            if (_slope != -4)
                _hSlope = _slope.hSlope;
            
            _slope = instance_place(x, y, o06_SlopeRight);
            
            if (_slope != -4)
                _hSlope = _slope.hSlope;
            
            _slope = instance_place(x, y, o06_SlopeUp);
            
            if (_slope != -4)
                _vSlope = _slope.vSlope;
            
            _slope = instance_place(x, y, o06_SlopeDown);
            
            if (_slope != -4)
                _vSlope = _slope.vSlope;
            
            _slope = instance_place(x, y, o06_SlopeCorner);
            
            if (_slope != -4)
            {
                if (_slope.image_yscale > 1)
                {
                    if (y < (_slope.y + ((_slope.x - x) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
                        _hSlope = 1 * sign(_slope.image_xscale);
                    else
                        _vSlope = 1 * sign(_slope.image_yscale);
                }
                else if (y > (_slope.y + ((_slope.x - x) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
                {
                    _hSlope = 1 * sign(_slope.image_xscale);
                }
                else
                {
                    _vSlope = 1 * sign(_slope.image_yscale);
                }
            }
            
            scr06_SetMovement(UnknownEnum.Value_0, _hSlope * fricSlope, _vSlope * fricSlope, true);
        }
        else if (heightLevel == 1)
        {
            if (!position_meeting(_tile_x, _tile_y, o06_Bridge) && !position_meeting(_tile_x, _tile_y, o06_MoveToHigh) && !position_meeting(_tile_x, _tile_y, o06_MoveToLow))
                scr06_MoveToHeightLevel(0);
        }
    }
    
    if (z == 0)
    {
        _noBridge = heightLevel == 0 || !place_meeting(x, y, o06_Bridge);
        
        if (isMoving && _noBridge)
        {
            if (place_meeting(x, y, o06_RoughGrass))
                ballSpeed = max(ballSpeed - 0.05, 0);
        }
        
        if (zVel <= 0 && isMoving && ballSpeed > 1)
        {
            var _flower = instance_place(x, y, o06_FlowerJump);
            
            if (instance_exists(_flower))
            {
                scrSfx(sfx_jump00, 55);
                ballSpeed = max(ballSpeed * 0.85, 0.25);
                zVel = clamp(ballSpeed, 2, 4);
                
                if (zVel >= 2.5)
                    highBounce = true;
                
                _flower.z = 4;
                _flower.image_speed = 0.6;
            }
        }
        
        if (state == UnknownEnum.Value_0 && _noBridge)
        {
            if (place_meeting(x, y, o06_Water))
            {
                if (!waterWalk && position_meeting(_tile_x, _tile_y, o06_Water))
                {
                    if (ballSpeed > 2)
                    {
                        scr06_SetMovement(UnknownEnum.Value_1, -0.2, 0, true);
                    }
                    else if (ballSpeed >= 0.1)
                    {
                        scr06_SetMovement(UnknownEnum.Value_1, -0.1, 0, true);
                    }
                    else
                    {
                        scrSfx(sfx_splash00, 70);
                        ballSpeed = 0;
                        state = UnknownEnum.Value_1;
                        miscCount = 50;
                        x = ((x div 16) * 16) + 8;
                        y = ((y div 16) * 16) + 8;
                        instance_create(x, y, o06_SplashEffect);
                        
                        if (_isPlayer)
                        {
                            with (o06_AimBall)
                                visible = false;
                        }
                    }
                }
            }
        }
        
        if (place_meeting(x, y, o06_SandTrap))
        {
            if ((!sandWalk && _noBridge) && !place_meeting(x, y, o06__Slope))
            {
                if (_isPlayer && !trigSandBrakeSfx && ballSpeed > 2)
                {
                    scrSfx(sfx_slash05, 55);
                    trigSandBrakeSfx = true;
                }
                
                ballSpeed = max(ballSpeed - 0.1, 0);
            }
            
            if (!terrainSand && ballSpeed > 0 && _noBridge)
            {
                terrainSand = true;
                fric = fricSand;
                alarm[0] = 1;
            }
        }
        else
        {
            fric = fricFlat;
        }
        
        if (_isPlayer && _noBridge && state == UnknownEnum.Value_0 && z == 0 && ballSpeed > 0 && place_meeting(x, y, o06_Pit) && !place_meeting(x, y, o06_bCyberGopher))
        {
            if (position_meeting(_tile_x, _tile_y, o06_Pit))
            {
                if (!place_meeting(x, y, o06__Slope))
                {
                    if (ballSpeed > 6)
                        scr06_SetMovement(UnknownEnum.Value_1, ballSpeed * 0.95, ballDir, false);
                    else if (ballSpeed > 2)
                        scr06_SetMovement(UnknownEnum.Value_1, ballSpeed * 0.8, ballDir, false);
                    else if (ballSpeed > 0.1)
                        scr06_SetMovement(UnknownEnum.Value_1, max(ballSpeed - 0.1, 0.1), ballDir, false);
                }
                
                if (ballSpeed <= 0.1)
                {
                    scrSfx(sfx_drop01, 60);
                    x = _tile_x;
                    y = _tile_y;
                    ballSpeed = 0;
                    state = UnknownEnum.Value_2;
                    miscCount = 50;
                    instance_create(x, y, o06_FallAnim);
                    o06_AimBall.visible = false;
                }
            }
            else if (lowSpeedCount >= 5 && moveDuration > 10 && ballSpeed <= 1 && !position_meeting(_tile_x, _tile_y, o06__Slope) && place_meeting(_tile_x + lengthdir_x(16, ballDir), _tile_y + lengthdir_y(16, ballDir), o06_Pit))
            {
                ballSpeed *= 0.8;
            }
        }
        
        if ((x < 0 || x > room_width || y < 0 || y > room_height) && !place_meeting(x, y, o06__Slope))
        {
            scrSfx(sfx_drop01, 60);
            ballSpeed = 0;
            state = UnknownEnum.Value_2;
            miscCount = 50;
            
            if (_isPlayer)
            {
                instance_create(x, y, o06_FallAnim);
                
                with (o06_AimBall)
                    visible = false;
            }
        }
        
        var _ground = instance_place(x, y, o06_FragileGround);
        
        if (instance_exists(_ground))
        {
            if (_ground.broken == 2)
            {
                if (state == UnknownEnum.Value_0)
                {
                    var tempSpeed = 0.05;
                    
                    if (ballSpeed > 2)
                    {
                        if (position_meeting(_tile_x, _tile_y, _ground) && ballSpeed > 4)
                        {
                            ballDir -= (angle_difference(ballDir, point_direction(x, y, _tile_x, _tile_y)) * 0.5);
                            zVel = 1.2;
                            ballSpeed *= 0.4;
                        }
                        
                        scr06_SetMovement(UnknownEnum.Value_1, ballSpeed - 0.05, ballDir, false);
                    }
                    else if (ballSpeed >= 0.1)
                    {
                        if (x < _ground.x)
                            scr06_SetMovement(UnknownEnum.Value_0, tempSpeed, 0, true);
                        else if (x > _ground.x)
                            scr06_SetMovement(UnknownEnum.Value_0, -tempSpeed, 0, true);
                        
                        if (y < _ground.y)
                            scr06_SetMovement(UnknownEnum.Value_0, 0, tempSpeed, true);
                        else if (y > _ground.y)
                            scr06_SetMovement(UnknownEnum.Value_0, 0, -tempSpeed, true);
                        
                        scr06_SetMovement(UnknownEnum.Value_1, ballSpeed - 0.1, ballDir, false);
                    }
                    else if (position_meeting(x, y, _ground.id))
                    {
                        scrSfx(sfx_drop01, 60);
                        x = ((x div 16) * 16) + 8;
                        y = ((y div 16) * 16) + 8;
                        ballSpeed = 0;
                        state = UnknownEnum.Value_2;
                        miscCount = 50;
                        
                        if (_isPlayer)
                        {
                            instance_create(x, y, o06_FallAnim);
                            
                            with (o06_AimBall)
                                visible = false;
                        }
                    }
                }
            }
            else if (_ground.broken == 0)
            {
                _ground.broken = 1;
            }
        }
    }
    
    var _hole = -4;
    
    if (_isPlayer)
        _hole = instance_place(x, y, o06_HoleUp);
    
    if (z == 0 && _hole == -4)
    {
        _hole = instance_place(x, y, o06_Hole);
        
        if (_hole == -4)
            _hole = instance_place(x, y, o06_HolePit);
        else if (_hole == -4)
            _hole = instance_place(x, y, o06_HoleSafe);
    }
    
    if (_hole != -4 && _hole.active)
    {
        o06__Game.startGame = false;
        var tempSpeed = 0.1;
        
        if (ballSpeed > 0.5)
            ballSpeed *= 0.8;
        
        if (x < _hole.x)
            scr06_SetMovement(UnknownEnum.Value_0, tempSpeed, 0, true);
        else if (x > _hole.x)
            scr06_SetMovement(UnknownEnum.Value_0, -tempSpeed, 0, true);
        
        if (y < _hole.y)
            scr06_SetMovement(UnknownEnum.Value_0, 0, tempSpeed, true);
        else if (y > _hole.y)
            scr06_SetMovement(UnknownEnum.Value_0, 0, -tempSpeed, true);
        
        if (scrDistanceToObject(_hole) <= 1 && ballSpeed < 0.2)
        {
            ballSpeed = 0;
            zVel = 0;
            
            if (!_isPlayer)
            {
                x = _hole.x;
                y = _hole.y;
                
                if (miscCount == 10)
                    instance_destroy();
                
                exit;
            }
            
            switch (_hole.object_index)
            {
                case o06_HoleUp:
                    state = UnknownEnum.Value_5;
                    
                    if (miscCount == 49 && instance_exists(o06__Game))
                    {
                        muteBGM();
                        scrSfx(sfx_magic05, 80);
                    }
                    
                    x = lerp(x, _hole.x, 0.5);
                    y = lerp(y, _hole.y, 0.5);
                    ballDir = ((miscCount / 50) * 360) + (50 - miscCount);
                    aimDir = ballDir;
                    z += ((50 - miscCount) / 25);
                    o06__Game.safeZone = false;
                    o06__Game.golfX = _hole.x;
                    o06__Game.golfY = _hole.y;
                    o06__Game.golfZ = 0;
                    
                    if (miscCount == 0)
                    {
                        z = 20;
                        room_goto(rm06_Golfania2);
                    }
                    
                    break;
                
                case o06_Hole:
                case o06_HolePit:
                case o06_HoleSafe:
                    x = _hole.x;
                    y = _hole.y;
                    visible = false;
                    
                    with (o06_PlayerBall)
                        sprite_index = s06_PlayerBall_InHole;
                    
                    if (_hole.safe)
                        o06__Game.safeZone = true;
                    
                    o06__Game.golfX = _hole.x;
                    o06__Game.golfY = _hole.y;
                    o06__Game.golfZ = z;
                    
                    if (_hole.warp)
                    {
                        state = UnknownEnum.Value_6;
                        
                        if (bgmTrig == 1 && instance_exists(o06__Game))
                        {
                            muteBGM();
                            scrSfx(sfx_hole00, 80);
                            bgmTrig = 2;
                        }
                        
                        if (miscCount == 0)
                        {
                            z = 40;
                            o06__Game.golfZ = z;
                            room_goto(rm06_Golfania);
                        }
                    }
                    else
                    {
                        scrSfx(sfx_bubble00c, 50);
                        
                        with (o06_Hole)
                            active = false;
                        
                        z = 0;
                    }
                    
                    break;
            }
        }
        else
        {
            miscCount = 50;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_5 = 5,
    Value_6
}
