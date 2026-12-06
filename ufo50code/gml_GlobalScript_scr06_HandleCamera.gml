function scr06_HandleCamera(arg0 = true)
{
    if (global.g06_inCutscene)
        exit;
    
    if (global.g06_game_state == UnknownEnum.Value_100 && !global.textboxExists)
    {
        ballSpeed = 0;
        
        with (o06_AimBall)
            visible = false;
        
        with (o06_pTeeHole)
        {
            o06_ScrollBall.x = x;
            o06_ScrollBall.y = y;
            
            if (state == 1)
                o06_ScrollBall.y -= min(o06_PlayerBall.tee_lerp / 2, 4) * 16;
            
            global.g06_direction_limit = 0;
            oCamera.lerp_speed = 0.2;
            oCamera.x_speed_max = 80;
            oCamera.y_speed_max = 80;
        }
        
        exit;
    }
    
    if (global.g06_game_state == UnknownEnum.Value_m99)
    {
        global.g06_freeLook = false;
        exit;
    }
    
    var _canFreeLook = arg0;
    
    with (o06_ParBot)
    {
        if (isFlying || alarm[2] >= 0)
            _canFreeLook = false;
    }
    
    with (o06_SwitchBarrier)
    {
        if (changing)
            _canFreeLook = false;
    }
    
    with (o06_bCyberGopher)
    {
        if (!global.textboxExists && (o06_ScrollBall.x == x && o06_ScrollBall.y == y))
            _canFreeLook = false;
    }
    
    if (!_canFreeLook)
        global.g06_freeLook = false;
    
    if (_canFreeLook && !global.g06_freeLook && !global.textboxExists && !isMoving && fire1pressed && !fire2)
    {
        if (global.g06_direction_limit != 90)
        {
            scrSfx(sfx_switch04, 50, false, false);
            scrollX = o06_ScrollBall.x;
            scrollY = o06_ScrollBall.y;
            global.g06_freeLook = true;
        }
    }
    
    if (global.g06_freeLook)
    {
        if (!fire1)
        {
            scrSfx(sfx_deselect01, 50, false, false);
            o06_ScrollBall.x = o06_zPlayer.x;
            o06_ScrollBall.y = o06_zPlayer.y;
            global.g06_direction_limit = 90;
            global.g06_freeLook = false;
            scrollXoff = 0;
            scrollYoff = 0;
        }
        else
        {
            with (oCamera)
            {
                lerp_speed = 1;
                x_speed_max = 8;
                y_speed_max = 8;
            }
            
            global.g06_direction_limit = 45;
            o06_ScrollBall.speed = 0;
            var viewx = camera_get_view_x(view_get_camera(0));
            var viewy = camera_get_view_y(view_get_camera(0));
            
            if (holdUp)
            {
                if (scrollYoff > 0)
                {
                    scrollYoff -= 4;
                }
                else if ((scrollY - o06_ScrollBall.y) < 224 && o06_ScrollBall.y > 108)
                {
                    with (o06_ScrollBall)
                        y -= 4;
                }
                else if ((viewy + 108 + scrollYoff) > (viewy + 8))
                {
                    scrollYoff -= 4;
                }
            }
            else if (holdDown)
            {
                if (scrollYoff < 0)
                {
                    scrollYoff += 4;
                }
                else if ((o06_ScrollBall.y - scrollY) < 224 && o06_ScrollBall.y < (room_height - 108))
                {
                    with (o06_ScrollBall)
                        y += 4;
                }
                else if ((viewy + 108 + scrollYoff) < ((viewy + 216) - 16))
                {
                    scrollYoff += 4;
                }
            }
            
            if (holdLeft)
            {
                if (scrollXoff > 0)
                {
                    scrollXoff -= 4;
                }
                else if ((scrollX - o06_ScrollBall.x) < 384 && o06_ScrollBall.x > 192)
                {
                    with (o06_ScrollBall)
                        x -= 4;
                }
                else if ((viewx + 192 + scrollXoff) > (viewx + 52))
                {
                    scrollXoff -= 4;
                }
            }
            else if (holdRight)
            {
                if (scrollXoff < 0)
                {
                    scrollXoff += 4;
                }
                else if ((o06_ScrollBall.x - scrollX) < 384 && o06_ScrollBall.x < (room_width - 192))
                {
                    with (o06_ScrollBall)
                        x += 4;
                }
                else if ((viewx + 192 + scrollXoff) < ((viewx + 384) - 52))
                {
                    scrollXoff += 4;
                }
            }
            
            with (o06_ScrollBall)
            {
                x = clamp(x, 192, room_width - 192);
                y = clamp(y, 108, room_height - 108);
            }
        }
    }
    else
    {
        var _playerFollow = true;
        
        if (powLevel > 0)
        {
            o06_ScrollBall.x = lerp(o06_ScrollBall.x, x + (cos(degtorad(aimDir)) * (scrollLevel * 3)), 0.2);
            o06_ScrollBall.y = lerp(o06_ScrollBall.y, y + (sin(degtorad(aimDir)) * (scrollLevel * 1.5) * -1), 0.2);
        }
        else
        {
            if (!global.textboxExists)
            {
                with (o06_ScrollBall)
                {
                    var _dir = point_direction(x, y, o06_AimBall.x, o06_AimBall.y);
                    var _dist = floor(distance_to_point(o06_AimBall.x, o06_AimBall.y + (other.z * (global.g06_inactive_time > 0))) / 8);
                    x += lengthdir_x(_dist, _dir);
                    y += lengthdir_y(_dist, _dir);
                }
            }
            
            if (!isMoving && global.g06_inactive_time <= 0)
            {
                with (o06_ParBot)
                {
                    if (isFlying || alarm[2] >= 0)
                    {
                        o06_ScrollBall.x = xstart;
                        o06_ScrollBall.y = ystart;
                        global.g06_direction_limit = 90;
                        oCamera.lerp_speed = 1;
                        other.ballSpeed = 0;
                        _playerFollow = false;
                        break;
                    }
                }
                
                with (o06_SwitchBarrier)
                {
                    if (changing)
                    {
                        o06_ScrollBall.x = x + 8;
                        o06_ScrollBall.y = y + 16;
                        global.g06_direction_limit = 90;
                        oCamera.lerp_speed = 1;
                        other.ballSpeed = 0;
                        _playerFollow = false;
                        break;
                    }
                }
                
                with (o06_bCyberGopher)
                {
                    if (!global.textboxExists || (o06_ScrollBall.x == x && o06_ScrollBall.y == y))
                    {
                        if ((myTurn == 3 && other.z == 0) || (myTurn == 1 && stateCount < 200) || state == 1 || state == 3 || talking)
                        {
                            o06_ScrollBall.x = x;
                            o06_ScrollBall.y = y;
                            global.g06_direction_limit = 90;
                            oCamera.lerp_speed = 1;
                            other.ballSpeed = 0;
                            _playerFollow = false;
                            break;
                        }
                    }
                }
            }
            
            if (_playerFollow)
            {
                with (oCamera)
                {
                    lerp_speed = 1;
                    x_speed_max = 8;
                    y_speed_max = 8;
                    
                    if (global.g06_direction_limit == 90)
                    {
                        lerp_speed = 1;
                        
                        with (o06_ScrollBall)
                        {
                            x = o06_zPlayer.x;
                            y = o06_zPlayer.y;
                        }
                        
                        if (point_distance(x, y, other.x, other.y) <= 8)
                        {
                            global.g06_direction_limit = 0;
                            x = o06_zPlayer.x;
                            y = o06_zPlayer.y;
                        }
                    }
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_100 = 100
}
