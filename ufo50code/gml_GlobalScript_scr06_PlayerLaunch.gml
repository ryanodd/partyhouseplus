function scr06_PlayerLaunch()
{
    launching = false;
    
    if (!place_meeting(x, y, o06_FragileGround) && !place_meeting(x, y, o06_Bridge) && !place_meeting(x, y, o06__Slope) && !place_meeting(x, y, o06_Water) && !place_meeting(x, y, o06_Pit))
    {
        launchX = x;
        launchY = y;
        aimDirLast = aimDir;
    }
    else if (!place_meeting(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06_FragileGround) && !place_meeting(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06_Bridge) && !place_meeting(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06__Slope) && !place_meeting(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06_Water) && !place_meeting(((x div 16) * 16) + 8, ((y div 16) * 16) + 8, o06_Pit))
    {
        launchX = ((x div 16) * 16) + 8;
        launchY = ((y div 16) * 16) + 8;
        aimDirLast = aimDir;
    }
    
    if (powLevel < 4)
        powLevel = powLevel / 100;
    
    scr06_SetMovement(UnknownEnum.Value_1, round(powLevel / 8) + 1, aimDir, false);
    isMoving = true;
    powLevel = 0;
    miscCount = 10;
    tBushSfx = 10;
    trigSandBrakeSfx = false;
    trigSpecialBrakeSfx = false;
    
    with (o06_ParBot)
    {
        if (active)
        {
            parCount--;
            parSub++;
            alarm[1] = 100;
        }
    }
    
    with (o06_bCyberGopher)
    {
        if (state == 2 && myTurn == 0)
            myPar--;
    }
    
    if (!sandWalk && instance_position(x, y, o06_SandTrap) && !instance_position(x, y, o06_Bridge))
    {
        scrSfx(sfx_sand00, 50);
        trigSandBrakeSfx = true;
        zVel = 2.5;
        ballSpeed = max(0.6, ballSpeed * 0.25);
        drawAimBall = true;
        highBounce = true;
        
        for (var i = 0; i < 2; i++)
        {
            var _fx = scrFX(s06_FxSandPuff, 0.1, x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8));
            _fx.flickerMode = true;
            _fx.flickerOn = 3;
        }
        
        if (!o06__Game.safeZone)
        {
            if (global.cheatID != 1)
                o06__Game.golfStrokes -= 1;
        }
        
        o06__Game.totalStrokesUsed++;
    }
    else if (instance_position(x, y, o06_Hole))
    {
        scrSfx(sfx_shot19c, 50);
        zVel = 2.5;
        ballSpeed *= 0.3;
        drawAimBall = true;
        highBounce = true;
        
        if (ballSpeed < 0.8)
            ballSpeed = 0.8;
        
        with (o06_PlayerBall)
            sprite_index = s06_PlayerBall;
        
        visible = true;
        
        with (instance_position(x, y, o06_Hole))
        {
            if (!warp && !o06__Game.safeZone)
            {
                if (global.cheatID != 1)
                    o06__Game.golfStrokes -= 1;
                
                o06__Game.totalStrokesUsed++;
            }
        }
    }
    else
    {
        if (zVel == 0)
        {
            if (instance_exists(o06__Game))
            {
                if (ballSpeed < 4)
                    scrSfx(sfx_club01a, 50);
                else
                    scrSfx(sfx_club01b, 50);
            }
            
            var _effectCount = clamp(round(ballSpeed / 2), 1, 3);
            var i = -_effectCount;
            
            while (i < _effectCount)
            {
                var dirFx = ballDir + ((i / _effectCount) * 180);
                var xFx = x + lengthdir_x(4, dirFx);
                var yFx = y + lengthdir_y(4, dirFx);
                var fx = scrFX(sFX_StarRotate, 0.5, xFx, yFx);
                fx.flickerMode = true;
                fx.direction = dirFx;
                fx.speed = speed * 0.1;
                i++;
            }
        }
        
        visible = true;
        
        if (!o06__Game.safeZone)
        {
            if (o06__Game.golfStrokes > 0)
            {
                if (global.cheatID != 1)
                    o06__Game.golfStrokes -= 1;
                
                o06__Game.totalStrokesUsed++;
            }
        }
    }
    
    moveDuration = 0;
    lowSpeedCount = 0;
}

enum UnknownEnum
{
    Value_1 = 1
}
