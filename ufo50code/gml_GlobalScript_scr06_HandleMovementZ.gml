function scr06_HandleMovementZ()
{
    z = max(0, z + zVel);
    
    if (z > 0)
        zVel = max(zVel - 0.1, -3);
    
    if (z == 0)
    {
        var _x_tile = (floor(x / 16) * 16) + 8;
        var _y_tile = (floor(y / 16) * 16) + 8;
        var _floorBounce = true;
        
        if (zVel < 0)
        {
            if (!(heightLevel == 1 && place_meeting(x, y, o06_Bridge)) && (place_meeting(x, y, o06_FragileGround) || position_meeting(_x_tile, _y_tile, o06_Pit)))
            {
                var _ground = instance_place(x, y, o06_FragileGround);
                
                if (_ground == -4 || (_ground != -4 && _ground.broken == 2))
                {
                    if (_ground != -4)
                    {
                        x = ((_ground.x div 16) * 16) + 8;
                        y = ((_ground.y div 16) * 16) + 8;
                    }
                    else
                    {
                        x = _x_tile;
                        y = _y_tile;
                    }
                    
                    ballSpeed = 0;
                    state = UnknownEnum.Value_2;
                    miscCount = 50;
                    
                    if (object_index == o06_zPlayer)
                    {
                        instance_create(x, y, o06_FallAnim);
                        
                        with (o06_AimBall)
                            visible = false;
                    }
                    
                    scrSfx(sfx_drop01, 55);
                }
            }
            else if (x < 0 || x > room_width || y < 0 || y > room_height)
            {
                ballSpeed = 0;
                state = UnknownEnum.Value_2;
                miscCount = 50;
                
                if (object_index == o06_zPlayer)
                {
                    instance_create(x, y, o06_FallAnim);
                    
                    with (o06_AimBall)
                        visible = false;
                }
                
                scrSfx(sfx_drop01, 55);
            }
            else if (place_meeting(x, y, o06_Mushroom))
            {
                scrSfx(sfx_jump00, 55);
                var _shroom = instance_place(x, y, o06_Mushroom);
                scr06_SetMovement(UnknownEnum.Value_1, max(point_distance(x, y, _shroom.x + 16, _shroom.y + 16) / 8, 1), point_direction(_shroom.x + 16, _shroom.y + 16, x, y), false);
                zVel = max(1, 4 - ballSpeed);
                z = 1;
                _floorBounce = false;
            }
            else if (place_meeting(x, y, o06_Switch))
            {
                var _switch = instance_place(x, y, o06_Switch);
                
                if (_switch.on == false)
                {
                    scrSfx(sfx_elec02, 60, false, false);
                    
                    with (o06_SwitchBarrier)
                        changing = true;
                    
                    _switch.on = true;
                    _switch.image_index = 1;
                    zVel = max(1, 4 - ballSpeed);
                    z = 1;
                    _floorBounce = false;
                }
            }
            else if (place_meeting(x, y, o06_WallShort))
            {
                if (instance_exists(o06__Game))
                    scrSfx(o06__Game.soundBonkWallHard[scrChoose(0, 1, 2)], 55);
                
                scr06_SetMovement(UnknownEnum.Value_1, max(1, ballSpeed * 0.8), ballDir + randSpace(80), false);
                zVel = max(abs(zVel * 0.8), 1);
                z = 1;
                _floorBounce = false;
            }
            else if (place_meeting(x, y, o06_FlowerJump) && zVel < -1)
            {
                scrSfx(sfx_jump00, 55);
                zVel = abs(zVel * 1.2);
                _floorBounce = false;
                
                if (ballSpeed == 0)
                    scr06_SetMovement(UnknownEnum.Value_1, 0.25, ballDir + randSpace(80), false);
            }
            else if (place_meeting(x, y, o06_SandTrap))
            {
                if (zVel < -1 && instance_exists(o06__Game))
                    scrSfx(o06__Game.soundBounceSand[scrChoose(0, 1, 2)], 30);
            }
            else if (position_meeting(_x_tile, _y_tile, o06_Water))
            {
                scrSfx(sfx_splash00, 70);
                zVel = 0;
                ballSpeed = 0;
                state = UnknownEnum.Value_1;
                x = _x_tile;
                y = _y_tile;
                instance_create(x, y, o06_SplashEffect);
                
                if (object_index == o06_zPlayer)
                {
                    miscCount = 50;
                    
                    with (o06_AimBall)
                        visible = false;
                }
            }
            else if (zVel < -2 && !place_meeting(x, y, o06_Water) && !place_meeting(x, y, o06_Bush) && !place_meeting(x, y, o06_Hole))
            {
                scrSfx(sfx_bonk08, 10);
            }
            
            if (position_meeting(x, y + 4, o06_Pit) || place_meeting(x, y, o06_Hole))
            {
                zVel = 0;
                ballSpeed = 0;
                var _snap = instance_place(x, y, o06_Hole);
                
                if (_snap != -4)
                {
                    x = _snap.x;
                    y = _snap.y;
                    
                    with (o06_PlayerBall)
                        sprite_index = s06_PlayerBall_InHole;
                }
            }
            else if (position_meeting(x, y + 4, o06_RoughGrass))
            {
                zVel *= 0.5;
            }
            else if (position_meeting(x, y, o06_SlopeUp))
            {
                if (ballSpeedVert > 0)
                    scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, -ballSpeedVert, false);
            }
            else if (position_meeting(x, y, o06_SlopeDown))
            {
                if (ballSpeedVert < 0)
                    scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, -ballSpeedVert, false);
            }
            else if (position_meeting(x, y, o06_SlopeLeft))
            {
                if (ballSpeedHorz > 0)
                    scr06_SetMovement(UnknownEnum.Value_0, -ballSpeedHorz, ballSpeedVert, false);
            }
            else if (position_meeting(x, y, o06_SlopeRight))
            {
                if (ballSpeedHorz < 0)
                    scr06_SetMovement(UnknownEnum.Value_0, -ballSpeedHorz, ballSpeedVert, false);
            }
            
            var _cornerSlope = scr06_GetSlopeCorner(x, y);
            
            if (!is_undefined(_cornerSlope))
            {
                if (_cornerSlope[0] != 0 && sign(ballSpeedHorz) != _cornerSlope[0])
                    scr06_SetMovement(UnknownEnum.Value_0, -ballSpeedHorz, ballSpeedVert, false);
                
                if (_cornerSlope[1] != 0 && sign(ballSpeedVert) != _cornerSlope[1])
                    scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, -ballSpeedVert, false);
            }
            
            if (instance_place(x, y, o06_Bush))
            {
                with (o06_Bush)
                {
                    if (place_meeting(x, y, other.id))
                    {
                        if (object_index == o06_zPlayer && other.tBushSfx == 0)
                        {
                            scrSfx(sfx_spin00, 55);
                            other.tBushSfx = 30;
                        }
                        
                        instance_destroy();
                    }
                }
            }
        }
        
        if (_floorBounce)
        {
            highBounce = false;
            
            if (abs(zVel) < 0.05)
            {
                z = 0;
                zVel = 0;
            }
            else
            {
                zVel = abs(zVel) * 0.5;
                ballSpeed *= 0.75;
            }
        }
        else if (object_index == o06_zPlayer)
        {
            with (o06_PlayerBall)
                wobble = 30;
        }
    }
    else if (highBounce && z > 16)
    {
        var _xcheck = x;
        var _ycheck = y;
        var _zcheck = z;
        var _zVel = zVel;
        
        repeat (100)
        {
            _xcheck += lengthdir_x(ballSpeed, ballDir);
            _ycheck += lengthdir_y(ballSpeed, ballDir);
            _zcheck += _zVel;
            
            if (_zcheck > 0)
                _zVel = max(_zVel - 0.1, -3);
            else
                break;
            
            if ((place_meeting(_xcheck, _ycheck, o06__Wall) && (room == rm06_Golfania2 || room == rm06_Golfania3 || z > 32)) || place_meeting(_xcheck, _ycheck, o06_WallCrack) || (heightLevel == 0 && place_meeting(_xcheck, _ycheck, o06_WallLow)) || (heightLevel == 1 && place_meeting(_xcheck, _ycheck, o06_WallHigh)) || _xcheck < 0 || _xcheck > room_width || _ycheck < 0 || _ycheck > room_height)
            {
                zVel -= 0.2;
                break;
            }
        }
    }
    
    if (abs(zVel) < 0.05)
    {
        if (abs(z) < 1 && zVel < 0)
            z = 0;
        
        zVel = 0;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
