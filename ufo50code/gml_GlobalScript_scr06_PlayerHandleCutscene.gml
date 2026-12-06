function scr06_PlayerHandleCutscene()
{
    if (false && freeMove)
    {
        scrGetInput(0);
        
        if (holdLeft)
            x -= 8;
        else if (holdRight)
            x += 8;
        
        if (holdUp)
            y -= 8;
        else if (holdDown)
            y += 8;
        
        z = 10;
        
        with (oCamera)
        {
            x = other.x;
            y = other.y;
        }
        
        with (o06_ScrollBall)
        {
            x = other.x;
            y = other.y;
        }
        
        with (o06__Game)
        {
            scrollX = other.x;
            scrollY = other.y;
        }
        
        with (o06_PlayerBall)
            visible = true;
        
        return true;
    }
    
    if (global.g06_game_state == UnknownEnum.Value_m99)
    {
        ballSpeed = 0;
        return true;
    }
    
    if (instance_exists(oDCut))
    {
        if (ballSpeed == 0 && z == 0)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                ballDir = rand(0, 359);
                ballSpeed = rand(3, 5);
                isMoving = true;
                miscCount = 30;
            }
        }
        
        return true;
    }
    
    if (global.g06_direction_limit == 90)
    {
        scr06_HandleCamera(false);
        
        if (z == 32)
            o06_PlayerBall.visible = false;
        else
            o06_PlayerBall.visible = true;
        
        if (point_distance(x, y, oCamera.x, oCamera.y) <= 8)
        {
            global.g06_direction_limit = 0;
            oCamera.x = x;
            oCamera.y = y;
        }
        
        return true;
    }
    
    var _in_cutscene = global.textboxExists;
    
    with (o06_Eagle)
    {
        if (isFlying)
            _in_cutscene = true;
    }
    
    with (o06_Birdie)
    {
        if (isFlying)
            _in_cutscene = true;
    }
    
    with (o06_bCyberGopher)
    {
        if ((myTurn == 3 && !other.isMoving && other.z == 0) || (myTurn == 2 && stateCount > 10) || (myTurn == 1 && !other.isMoving && stateCount < 200) || state == 1 || state == 3 || talking || hp <= 0)
            _in_cutscene = true;
    }
    
    if (!isMoving)
    {
        with (o06_ParBot)
        {
            if (isFlying || alarm[2] >= 0)
                _in_cutscene = true;
        }
    }
    
    if (!isMoving)
    {
        with (o06_SwitchBarrier)
        {
            if (changing)
                _in_cutscene = true;
        }
    }
    
    if (_in_cutscene)
    {
        pauseCount = pauseCountMax;
        
        if (state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
        {
            visible = false;
            
            with (o06_PlayerBall)
                visible = false;
        }
        
        var _fric = fric;
        
        if (z == 0)
            _fric = fric / 2;
        
        scr06_SetMovement(UnknownEnum.Value_1, approach(ballSpeed, 0, max(_fric, 0.01)), ballDir, false);
        
        if (ballSpeed == 0)
            isMoving = false;
        
        if (scrollLevel > 0)
            scrollLevel -= 1;
        
        global.g06_freeLook = false;
        launching = false;
        powLevel = 0;
        ballSpeedHorz = lengthdir_x(ballSpeed, ballDir);
        ballSpeedVert = lengthdir_y(ballSpeed, ballDir);
        x += ballSpeedHorz;
        y += ballSpeedVert;
        ballSpeed = point_distance(0, 0, ballSpeedHorz, ballSpeedVert);
        scr06_HandleBounce();
        scr06_HandleMovementZ();
        scr06_HandleCamera(false);
        return true;
    }
    
    if (global.g06_inactive_time >= 0)
    {
        if (state == UnknownEnum.Value_7)
        {
            global.g06_inactive_time = 50;
            o06_PlayerBall.visible = false;
            o06_AimBall.visible = false;
            miscCount -= 1;
            
            if (miscCount == 0)
                state = UnknownEnum.Value_0;
            
            return true;
        }
        
        if (place_meeting(x, y, o06_HoleUp) || place_meeting(x, y, o06_Hole))
        {
            z = lerp(z, 0, 0.1);
        }
        else
        {
            zVel -= 0.2;
            z = max(0, z + zVel);
            
            if (z == 0)
                zVel *= -0.5;
        }
        
        aimDir = aimDirLast;
        o06_PlayerBall.visible = (global.g06_inactive_time % 2) == 0;
        ballSpeed = 0;
        
        if (global.g06_inactive_time == 0)
        {
            if (bgmTrig == 0)
            {
                if (room == rm06_Golfania)
                    scrBGM(bgm06_cave);
                else if (room == rm06_Golfania2)
                    scrBGM(bgm06_overworld);
                else
                    scrBGM(bgm06_deep);
                
                bgmTrig = 1;
            }
            
            o06_PlayerBall.visible = true;
            o06_AimBall.visible = true;
        }
        
        return true;
    }
    
    if (state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
    {
        with (o06_PlayerBall)
            visible = false;
        
        visible = false;
        ballSpeed = 0;
        miscCount = max(miscCount - 1, 0);
        
        if (miscCount == 0)
        {
            global.g06_inactive_time = floor((abs(x - launchX) / oCamera.x_speed_max) + (abs(y - launchY) / oCamera.y_speed_max)) + 30;
            
            if (o06__Game.golfStrokes > 0)
            {
                flagSkipCount = 30;
                x = launchX;
                y = launchY;
                heightLevel = launchHeight;
                zVel = 0;
                z = 0;
                aimDir = aimDirLast;
                ballDir = aimDir;
                state = UnknownEnum.Value_0;
                visible = true;
                
                with (o06_AimBall)
                    visible = true;
                
                with (o06_PlayerBall)
                {
                    visible = true;
                    x = other.x;
                    y = other.y;
                    
                    if (place_meeting(other.x, other.y, o06_Hole))
                    {
                        sprite_index = s06_PlayerBall_InHole;
                    }
                    else
                    {
                        sprite_index = defaultBallSprite;
                        other.z = 32;
                    }
                }
            }
            else
            {
                pauseCount = pauseCountMax;
                global.g06_game_state = UnknownEnum.Value_m99;
            }
            
            with (o06_ScrollBall)
            {
                x = other.x;
                y = other.y;
            }
            
            global.g06_direction_limit = 90;
            
            with (o06_Hole)
                active = false;
            
            with (o06_HoleSafe)
                active = false;
            
            with (o06_HoleUp)
                active = false;
        }
        
        return true;
    }
    
    if (global.g06_game_state == UnknownEnum.Value_100 || global.g06_game_state == UnknownEnum.Value_200)
    {
        z = max(z + zVel, 0);
        zVel -= 0.2;
        
        if (z == 0)
            zVel = 0;
        
        ballSpeed = 0;
        return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_1,
    Value_2,
    Value_7 = 7,
    Value_100 = 100,
    Value_200 = 200
}
