if (global.g06_inCutscene)
{
    global.g06_inactive_time = 50;
    exit;
}

tBushSfx = max(tBushSfx - 1, 0);

if (scr06_PlayerHandleCutscene())
    exit;

if (pauseCount > 0)
{
    pauseCount -= 1;
    exit;
}

if (place_meeting(x, y, o06_SafeZone))
    o06__Game.safeZone = true;

if (flagSkipCount > 0)
{
    if (ballSpeed > 0)
    {
        flagSkipCount -= 1;
    }
    else
    {
        var flag = instance_nearest(x, y, o06_Flag);
        
        if (instance_exists(flag))
        {
            if (distance_to_point(flag.x + 8, flag.y + 8) > 32)
                flagSkipCount = 0;
        }
    }
}

if (ballSpeed > 0 && ballSpeed <= 1 && z == 0 && zVel == 0)
{
    lowSpeedCount += 1;
    
    if (lowSpeedCount > 180)
    {
        scr06_SetMovement(UnknownEnum.Value_1, rng_random_double(1, 2), rng_random_int(0, 360), false);
        zVel = rng_random_double(1, 1.5);
        lowSpeedCount = 0;
    }
}
else
{
    lowSpeedCount = 0;
}

var _xcheck = (floor(x / 16) * 16) + 8;
var _ycheck = (floor(y / 16) * 16) + 8;
var overDeadlyPit = ((place_meeting(x, y, o06_bCyberGopher) || !position_meeting(_xcheck, _ycheck, o06_Pit)) && x > 0 && y > 0 && x < room_width && y < room_width) ? false : (state == UnknownEnum.Value_0 && z == 0 && (heightLevel == 0 || !place_meeting(x, y, o06_Bridge)));
prevX = x;
prevY = y;
scrGetInput(0);

if (powLevel > 0)
    aimVelMax = floor(powLevelMax / scrollLevel);
else
    aimVelMax = 8;

if (!global.g06_freeLook && miscCount == 0)
    scr06_PlayerAim();

if (ballSpeed < 0.2 && pauseCount == 0 && miscCount <= 0 && z == 0 && zVel == 0)
{
    if (isMoving)
    {
        isMoving = false;
        mushroomBounces = 0;
        moveDuration = 0;
        sandJumped = false;
        brakeCount = 0;
        
        if (overDeadlyPit)
        {
            scrSfx(sfx_drop01, 60);
            ballSpeed = 0;
            state = UnknownEnum.Value_2;
            miscCount = 50;
            x = _xcheck;
            y = _ycheck;
            instance_create(x, y, o06_FallAnim);
            o06_AimBall.visible = false;
            exit;
        }
        
        if (place_meeting(x, y, o06_WallLow) || place_meeting(x, y, o06_WallHigh) || place_meeting(x, y, o06__Wall) || place_meeting(x, y, o06_WallShort))
        {
            var _collide = instance_place(x, y, o06__Wall);
            
            if (_collide == -4)
                _collide = instance_place(x, y, o06_WallShort);
            else if (_collide == -4)
                _collide = instance_place(x, y, o06_WallLow);
            else if (_collide == -4)
                _collide = instance_place(x, y, o06_WallHigh);
            
            if (_collide != -4)
            {
                repeat (12)
                {
                    if (_collide.bbox_left < x && _collide.bbox_right > x)
                    {
                        if (mean(_collide.bbox_top, _collide.bbox_bottom) > y)
                            y--;
                        else
                            y++;
                    }
                    else if (mean(_collide.bbox_left, _collide.bbox_right) > x)
                    {
                        x--;
                    }
                    else
                    {
                        x++;
                    }
                    
                    if (!place_meeting(x, y, o06_WallLow) && !place_meeting(x, y, o06_WallHigh) && !place_meeting(x, y, o06__Wall) && !place_meeting(x, y, o06_WallShort))
                        break;
                }
            }
        }
        
        if (!place_meeting(x, y, o06_FragileGround) && !place_meeting(x, y, o06_Bridge) && !place_meeting(x, y, o06__Slope) && !place_meeting(x, y, o06_Water) && !place_meeting(x, y, o06_Pit) && !place_meeting(x, y, o06_FlowerJump) && !overDeadlyPit)
        {
            launchX = x;
            launchY = y;
            launchHeight = heightLevel;
        }
        else if (!place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06_FragileGround) && !place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06_Bridge) && !place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06__Slope) && !place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06_Water) && !place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06_Pit) && !place_meeting((floor(x div 16) * 16) + 8, (floor(y div 16) * 16) + 8, o06_FlowerJump) && !overDeadlyPit)
        {
            launchX = (floor(x div 16) * 16) + 8;
            launchY = (floor(y div 16) * 16) + 8;
            launchHeight = heightLevel;
        }
        
        if (instance_exists(o06__Game) && o06__Game.safeZone && !place_meeting(x, y, o06_SafeZone))
            o06__Game.safeZone = false;
        
        var _canfill = true;
        
        with (o06_bCyberGopher)
        {
            if (myTurn == 2)
                _canfill = false;
        }
        
        if (room == rm06_Golfania3 && o06__Game.golfStrokes < min(10, o06__Game.golfStrokesMax / 4) && _canfill)
            scr06_AidBall();
    }
    
    if (instance_exists(o06__Game) && o06__Game.golfStrokes == 0)
    {
        ballSpeed = 0;
        pauseCount = pauseCountMax;
        global.g06_game_state = UnknownEnum.Value_m99;
        exit;
    }
    
    if (fire2pressed && !launching && !global.g06_freeLook)
    {
        scrSfx(sfx_charge05, 50);
        
        if (position_meeting(x, y, o06_Hole) || (!sandWalk && position_meeting(x, y, o06_SandTrap) && !position_meeting(x, y, o06_Bridge)))
            o06_AimBall.launch_mode = 1;
        else
            o06_AimBall.launch_mode = 0;
        
        launching = true;
    }
    
    if (launching && fire2)
    {
        if (numCycles >= 6)
            powCycle += ceil(powCycleSpeed / 4);
        else if (numCycles >= 3)
            powCycle += ceil(powCycleSpeed / 2);
        else
            powCycle += powCycleSpeed;
        
        if (powCycle >= 360)
        {
            powCycle -= 360;
            
            if (numCycles < 6)
                numCycles++;
        }
        
        powLevel = 2 + ((0.5 - lengthdir_x(0.5, powCycle)) * (powLevelMax - 2));
        scrollLevel = max(powLevel, scrollLevel);
        
        if (global.g06_freeLook)
        {
            o06_ScrollBall.x = scrollX;
            o06_ScrollBall.y = scrollY;
            global.g06_freeLook = false;
        }
        
        if (fire1pressed)
        {
            scrSfx(sfx_deselect02, 50);
            launching = false;
            scrollLevel = 0;
            powLevel = 0;
            numCycles = 0;
        }
    }
    else
    {
        powCycle = 0;
        numCycles = 0;
    }
    
    if (launching && fire2released)
        scr06_PlayerLaunch();
}
else
{
    isMoving = true;
    moveDuration++;
    
    if (ballSpeed > 0 || abs(zVel) > 0)
    {
        aimDir = ballDir;
        
        if (position_meeting((floor(x / 16) * 16) + 2, y + 4, o06_Water) && position_meeting((floor(x / 16) * 16) + 14, y + 4, o06_Water) && z == 0 && !place_meeting(x, y, o06_Bridge))
        {
            with (o06_PlayerBall)
                sprite_index = s06_PlayerBall_InHole;
        }
        else
        {
            with (o06_PlayerBall)
                sprite_index = defaultBallSprite;
        }
    }
    
    if (instance_exists(o06__Game) && o06__Game.golfBrake && fire1 && z == 0 && brakeCount < brakeCountMax && !position_meeting((floor(x / 16) * 16) + 2, y + 4, o06_Water))
    {
        if (!trigSpecialBrakeSfx && ballSpeed > 1)
        {
            scrSfx(sfx_skid00, 60);
            trigSpecialBrakeSfx = true;
        }
        
        if (ballSpeed > 0.5 || (ballSpeed > 0.3 && !place_meeting(x, y, o06__Slope)))
            ballSpeed = approach(ballSpeed, 0.3, 0.1);
        
        if (ballSpeed > 1)
        {
            if (scrIRandomRange(0, 3) == 0)
            {
                var fx = scrFX(sFX_CloudPuff, 0.2, x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4));
                fx.depth = depth + 5;
                fx.direction = 90;
                fx.speed = scrIRandomRange(5, 10) * 0.1;
                fx.flickerMode = true;
                fx.flickerOn = 3;
            }
        }
        
        brakeCount++;
    }
    else
    {
        trigSpecialBrakeSfx = false;
    }
    
    if (sandWalk && fire2pressed && ballSpeed > 0.5 && instance_position(x, y, o06_SandTrap) && !instance_position(x, y, o06_Bridge) && z == 0 && zVel == 0)
    {
        scrSfx(sfx_slash10, 60);
        zVel = 3;
        ballSpeed *= 0.4;
        highBounce = true;
        sandJumped = true;
        
        with (oFxDummy)
            instance_destroy();
        
        var dirFx = scrIRandomRange(0, 11) * 30;
        
        for (var i = 0; i < 3; i++)
        {
            var xFx = x + lengthdir_x(12, dirFx + (i * 120));
            var yFx = y + lengthdir_y(12, dirFx + (i * 120));
            var fx = scrFX(s06_FxSandPuff, 0.1, xFx, yFx);
            fx.flickerMode = true;
            fx.flickerOn = 3;
        }
    }
    
    if (ballSpeed <= 0.2 && zVel == 0)
        miscCount = max(miscCount - 1, 0);
    else
        miscCount = max(10, miscCount);
    
    if (miscCount == 0 && state == UnknownEnum.Value_7)
        state = UnknownEnum.Value_0;
    
    if (buster)
    {
        busterCount = max(busterCount - 1, 0);
        
        if (busterCount == 0 && ballSpeed > 1 && collision_line(x, y, x + (ballSpeedHorz * 10), y + (ballSpeedVert * 10), o06_WallCrack, false, true) != -4)
        {
            with (instance_create(x, y - z, oFX_TimedSprite))
            {
                depth = o06_PlayerBall.depth + 10;
                sprite_index = s06_PlayerTrail;
                alarm[0] = 10;
                image_speed = 0.5;
                flicker = true;
            }
            
            busterCount = 4;
        }
    }
    
    launching = false;
    scrollLevel = 0;
    powLevel = 0;
}

if (!fire2)
{
    if (scrollLevel > 0)
        scrollLevel--;
}

if (ballSpeed > 0 && z == 0)
    scr06_SetMovement(UnknownEnum.Value_1, max((ballSpeed * fricMult) - (fric * 2), 0), ballDir, false);

if (isMoving)
{
    scr06_HandleMovementZ();
    scr06_HandleMovement();
}

if (heightLevel == 0)
    depth = 500;

if (instance_place(x, y, o06_Bridge) && heightLevel == 0)
{
    o06_PlayerBallOutline.visible = true;
    o06_AimBallOutline.visible = true;
}
else
{
    if (z > 8)
        depth = 50;
    
    o06_PlayerBallOutline.visible = false;
    o06_AimBallOutline.visible = false;
}

scr06_HandleCamera();

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_1,
    Value_2,
    Value_7 = 7
}
