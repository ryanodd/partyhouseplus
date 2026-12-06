if (tPhantom > 0)
    tPhantom--;

if (!myTurn)
    exit;

if (!inHole)
    scrGetInput(num);

if (aimDly > 0)
    aimDly--;

if (brakeDly > 0)
    brakeDly--;

if (gravDly > 0)
    gravDly--;

if (holeInOneDelay > 0)
{
    holeInOneDelay--;
    
    if (holeInOneDelay == 0)
    {
        muteBGM();
        bgmRetrig = true;
    }
}

if (tExplode > 0)
{
    tExplode--;
    
    if ((tExplode % 4) == 0)
    {
        var _x = xExplode + scrIRandomRange(-12, 12);
        var _y = yExplode + scrIRandomRange(-16, 16);
        var fx = scrFX(sFX_ExplosionSmall, 0.5, _x, _y);
        fx.depth = depth - 10;
    }
}

if (flamingBallTimer != -1)
{
    if ((flamingBallTimer % 10) == 0)
    {
        var fireFx = scrFX(s23_FxFire, 0.25, x, y);
        fireFx.direction = 90;
        fireFx.speed = 0.5;
        fireFx.depth = depth + 1;
        fireFx.flickerMode = true;
    }
    
    if (flamingBallTimer > 0)
    {
        flamingBallTimer--;
        
        if (flamingBallTimer == 0)
            flamingBallTimer = -1;
    }
}

allowFreeMovement = true;

if (state == STATE_CAMERA_MANUAL)
{
    if (holdLeft)
        camX -= 4;
    else if (holdRight)
        camX += 4;
    
    camX = clamp(camX, 0, subRoomWidth - 384);
    set_xview(camX);
    
    if (!fire1)
    {
        with (o23_Mas)
            scrSfx(soundCameraRelease, 50, false, false);
        
        scr23_SetDM(DM_OFF);
        state = STATE_SHOT_AIM;
    }
    
    exit;
}

if (state == STATE_SHOT_AIM)
{
    if (fire1pressed && shotCharge == 0)
    {
        with (o23_Mas)
            scrSfx(soundCameraActivate, 50);
        
        idleTime = 0;
        scr23_SetDM(DM_CAMERA_MANUAL);
        aimInputActive = false;
        camX = floor(camX);
        state = STATE_CAMERA_MANUAL;
        exit;
    }
    
    if (!aimInputActive)
    {
        var _activate = false;
        var _xIdeal = camX + 192 + camScreenOffset;
        
        if (abs(x - _xIdeal) < 64)
            _activate = true;
        
        if (camX == 0)
            _activate = true;
        
        if (camX == (subRoomWidth - 384) && !newStage)
            _activate = true;
        
        if (_activate)
        {
            newStage = false;
            
            if (newShot)
            {
                scr23_SetDM(DM_PLAYER_READY, false, num);
                newShot = false;
            }
            
            aimInputActive = true;
        }
        
        exit;
    }
    
    if (shotCharge == 0)
    {
        if (idleTime++ >= 1200)
        {
            idleTime = -500;
            scr23_SetDM(DM_UFO);
        }
    }
    
    if (pressLeft || pressRight)
        aimDly = 10;
    
    var _aimAdd = 2;
    
    if (aimDly != 0)
        _aimAdd = 1;
    
    if (holdLeft)
        aim += _aimAdd;
    else if (holdRight)
        aim -= _aimAdd;
    
    aim = clamp(aim, 0, 180);
    var _chargeAdd = 0.02;
    
    if (fire2pressed)
    {
        if (shotCharge == 0)
        {
            with (o23_Mas)
                scrSfx(soundShotCharge, 50);
            
            scr23_SetDM(DM_SHOT_CHARGE);
            shotCharge += _chargeAdd;
            tPhantom = 0;
        }
    }
    else if (shotCharge > 0)
    {
        if (fire2)
        {
            shotChargeFlash = ++shotChargeFlash % 6;
            shotCharge = min(shotCharge + _chargeAdd, 1);
            tOverload++;
            
            if (tOverload == 90)
            {
                scr23_SetDM(DM_WARNING);
            }
            else if (tOverload >= 120)
            {
                with (o23_Mas)
                    scrSfx(soundOvercharge, 50);
                
                scr23_SetDM(DM_OFF);
                shotCount++;
                
                if (aim < 90)
                    xExplode = x - 6;
                else
                    xExplode = x + 6;
                
                yExplode = y - 12;
                tExplode = 24;
                logX[shotCount] = x;
                logY[shotCount] = y;
                state = STATE_BALL_RESPAWN;
                exit;
            }
        }
        else
        {
            if (shotCharge < 1)
            {
                with (o23_Mas)
                    scrSfx(soundShotWeak, 50);
                
                scr23_SetDM(DM_OFF);
            }
            else
            {
                with (o23_Mas)
                    scrSfx(soundShotStrong, 50);
                
                scr23_SetDM(DM_SHOT);
                scrFFrame(10);
                tTrail = 6;
                
                for (var i = 0; i < 5; i++)
                {
                    xTrail[i] = x;
                    yTrail[i] = y;
                }
            }
            
            if (aim <= 90)
                dirPhantom = 1;
            else
                dirPhantom = -1;
            
            tPhantom = 60;
            var _shotSpd = 6 * ((shotCharge * 0.9) + 0.1);
            scr23_calc(SET_DIRECTION, aim);
            scr23_calc(SET_SPEED, _shotSpd);
            var fx = scrFX(s23_FxShot, 0.5, x, y);
            fx.depth = depth - 1;
            brakeDly = 5;
            shotCount++;
            dunkReady = true;
            
            if (direction == 0 || direction == 180)
            {
                gravDly = 0;
                state = STATE_ROLLING;
            }
            else
            {
                gravDly = 4;
                state = STATE_IN_AIR;
            }
        }
    }
}

if (state == STATE_IN_AIR)
    event_user(EVENT_MOVEMENT_AIR);

if (state == STATE_ROLLING)
    event_user(EVENT_MOVEMENT_GROUND);

if (state == STATE_SHOT_COOLDOWN)
{
    if ((++t % 20) == 0)
    {
        state = STATE_TURN_END;
        
        with (o23_Mas)
            event_user(EVENT_TURN_ORDER);
    }
}

x = clamp(x, 4, subRoomWidth - 4);
y = clamp(y, camera_get_view_y(view_get_camera(0)) + 4, (camera_get_view_y(view_get_camera(0)) + 224) - 4);

if (place_meeting(x, y, oBlockPar))
{
    var _safety = 0;
    
    while (place_meeting(x, y, o23_BD1) || place_meeting(x, y, o23_BD2))
    {
        y--;
        yy = y;
        
        if (_safety++ >= 100)
            break;
    }
    
    _safety = 0;
    
    while (place_meeting(x, y, o23_BD3) || place_meeting(x, y, o23_BD4))
    {
        y++;
        yy = y;
        
        if (_safety++ >= 100)
            break;
    }
    
    if (place_meeting(x, y, oBlockPar))
    {
        for (var i = 0; i < 4; i++)
        {
            var _dir = i * 90;
            
            for (var j = 1; j <= 4; j++)
            {
                var _xTest = x + lengthdir_x(j, _dir);
                var _yTest = y + lengthdir_y(j, _dir);
                
                if (!place_meeting(_xTest, _yTest, oBlockPar))
                {
                    x = _xTest;
                    y = _yTest;
                    xx = x;
                    yy = y;
                    break;
                }
            }
        }
    }
    
    var _zipLeft = x > (subRoomWidth * 0.5);
    var _zipUp = y > (camera_get_view_y(view_get_camera(0)) + 80);
    _safety = 0;
    
    while (place_meeting(x, y, oBlockPar))
    {
        if (_zipLeft)
            x--;
        else
            x++;
        
        if (_zipUp)
            y--;
        else
            y++;
        
        xx = x;
        yy = y;
        
        if (_safety++ >= 100)
            break;
    }
}

if (place_meeting(x, y, o23_Killzone))
{
    shotCount--;
    goalDist = lastDist;
    x = logX[shotCount];
    y = logY[shotCount];
    xx = x;
    yy = y;
    state = STATE_TURN_END;
    
    with (o23_Mas)
        event_user(EVENT_TURN_ORDER);
}

if (state == STATE_IN_AIR || state == STATE_ROLLING)
{
    goalDist = round(abs(x - (currGoal.x + 8)));
    
    if (fire1pressed)
        scr23_SetDM(DM_CAMERA_NOPE, true);
    
    var _meta = instance_place(x, y, o23_MetaSecret);
    
    if (verify(_meta))
    {
        var metaMessage = scrStringManual("game_meta_message_23", 0);
        scr23_SetDM(DM_META_MESSAGE, false, false, metaMessage);
        
        with (_meta)
            instance_destroy();
    }
    
    var trash = instance_place(x, y, o23_trash);
    
    if (verify(trash))
    {
        if (trash.image_speed == 0)
        {
            with (o23_Mas)
                scrSfx(soundTrashBreak[scrIRandom(2)], 50, false, false);
            
            scr23_SetDM(DM_BREAK);
            trash.image_index = 3;
            trash.image_speed = 1/3;
        }
    }
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 168))
    {
        if (!inHole)
        {
            t = -30;
            
            if (!inWater)
            {
                with (o23_Mas)
                    scrSfx(soundInPit, 50);
                
                scr23_SetDM(DM_PIT);
            }
            
            state = STATE_BALL_RESPAWN;
        }
        else if ((++t % 60) == 0)
        {
            state = STATE_IN_HOLE;
            
            with (o23_Mas)
                event_user(EVENT_TURN_ORDER);
        }
    }
    
    var _hole = instance_place(x, y, o23_Goal);
    
    if (verify(_hole) && !inHole)
    {
        inHole = true;
        dunkReady = false;
        var _currHole = stageSequence[global.g23_currStage];
        var _par = 0;
        
        with (o23_Mas)
        {
            _par = holePar[_currHole];
            shotCount[other.num] = other.shotCount;
        }
        
        if (shotCount == 1)
        {
            scrBGM(bgm23_holeInOne, false);
            scrWin(global.GARDEN_WIN);
            global.g23_holeInOnes++;
            holeInOneDelay = 330;
        }
        
        if (shotCount <= _par)
        {
            with (o23_Mas)
                scrSfx(soundConfetti, 70);
            
            var _max = max(1, _par - (shotCount - 1));
            
            for (var i = 0; i < _max; i++)
            {
                for (var j = 0; j < 8; j++)
                {
                    var _dir = point_direction(0, 0, (j * 2) - 8, -8);
                    var _x = _hole.x + (j * 2) + scrIRandomRange(-4, 4);
                    var _y = _hole.y;
                    var _fx = instance_create(_x, _y, o23_FXConfetti);
                    
                    with (_fx)
                    {
                        hspeed = lengthdir_x(scrIRandomRange(0, 2), _dir);
                        vspeed = lengthdir_y(scrIRandomRange(10, 20), _dir);
                        alarm[1] = (i * 10) + scrIRandomRange(1, 5);
                    }
                }
            }
        }
        else
        {
            with (o23_Mas)
                scrSfx(soundInHole, 70);
        }
        
        with (o23_FXApplause)
            alarm[1] = scrIRandom(20);
        
        if (global.g23_playerGolfer[num] == 3)
            global.solutionState = true;
        
        if (shotCount == 1)
            scr23_SetDM(DM_HOLE_IN_ONE, false, num);
        else if (flamingBallTimer != -1)
            scr23_SetDM(DM_DUNK);
        else if (shotCount < _par)
            scr23_SetDM(DM_UNDER_PAR);
        else if (shotCount == _par)
            scr23_SetDM(DM_PAR);
        else
            scr23_SetDM(DM_GOAL);
    }
}
else if (state == STATE_BALL_RESPAWN)
{
    if (t++ >= 60)
    {
        t = 0;
        goalDist = lastDist;
        
        if (shotCount > 0)
        {
            logX[shotCount] = logX[shotCount - 1];
            logY[shotCount] = logY[shotCount - 1];
        }
        
        x = logX[shotCount];
        y = logY[shotCount];
        xx = x;
        yy = y;
        state = STATE_TURN_END;
        
        with (o23_Mas)
            event_user(EVENT_TURN_ORDER);
    }
}

if (tTrail > 0)
{
    tTrail--;
    
    for (var i = 4; i > 0; i--)
    {
        xTrail[i] = xTrail[i - 1];
        yTrail[i] = yTrail[i - 1];
    }
    
    xTrail[0] = x;
    yTrail[0] = y;
}
