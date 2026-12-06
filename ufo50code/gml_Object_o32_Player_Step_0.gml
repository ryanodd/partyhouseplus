if (!instance_exists(o32_Mas))
    exit;

if (tIframes > 0)
    tIframes--;

if (tCollisionShakeX > 0)
    tCollisionShakeX--;

if (tCollisionShakeY > 0)
    tCollisionShakeY--;

if (grassTurnCount > 0)
    grassTurnCount--;

if (tRattle > 0 || yRattleOffset != 0)
{
    tRattle--;
    
    if (tRattle <= 0)
    {
        tRattle = 0;
        yRattleOffset = 0;
    }
}

if (!death)
{
    if (tDamaged > 0)
        tDamaged--;
}

if (dSpeed >= 3 && tIframes == 0)
{
    if (life < lifeMax)
    {
        lifeCharge++;
        lifeCharging = true;
        
        if (lifeCharge >= lifeChargeMax)
        {
            with (o32_Mas)
                scrSfx(soundLifeRefill, 60);
            
            life++;
            
            if (life < lifeMax)
                lifeCharging = false;
            
            lifeCharge = 0;
        }
    }
}
else
{
    if (lifeCharge > 0)
        lifeCharge--;
    
    if (lifeCharge == 0)
        lifeCharging = false;
}

var respawnPoint = instance_nearest(x, y, o32_RespawnPoint);

if (instance_exists(respawnPoint))
{
    returnPosx = respawnPoint.x;
    returnPosy = respawnPoint.y;
    returnPosDir = respawnPoint.dir;
}

scrGetInput(0);

if (hitDly > 0)
{
    hitDly--;
    scrInputClear();
}

if (!active || death || drowned || intro)
    scrInputClear();

if (intro)
{
    introTimer++;
    
    if (introTimer < 20)
        exit;
    
    if (introTimer == 28)
    {
        with (o32_Mas)
        {
            mute(soundDayStart);
            
            if (dayEvent == EVENT_RAIN)
                scrBGM(bgm32_rain);
            else
                scrBGM(bgm32_gameplay);
            
            statePortrait = PORTRAIT_DRIVE;
            tPointer = 150;
        }
        
        visible = true;
    }
    
    var initialWait = 39;
    
    if (introTimer < initialWait)
    {
        dir = 270;
        dirAim = 270;
        dSpeed = 4;
    }
    else if (introTimer < (initialWait + 30))
    {
        o32_Mas.turnPortrait = 1;
        dirAim = approach(dirAim, 0, 10);
        
        if ((introTimer % 3) == 0)
            instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
    }
    else if (introTimer == (initialWait + 40))
    {
        o32_Mas.turnPortrait = 0;
    }
    
    if (dirAim == 0)
        dir = approach(dir, dirAim, 13);
    else
        dir = approach(dir, dirAim, 5);
    
    if (introTimer > (initialWait + 60))
    {
        intro = false;
        
        with (o32_Mas)
            initTrig = true;
        
        exit;
    }
    
    xx += lengthdir_x(dSpeed, dir);
    yy += lengthdir_y(dSpeed, dir);
    x = round(xx);
    y = round(yy);
    image_index = round(dirAim / 45);
    exit;
}

turn = 0;

if (holdLeft)
{
    turn = 1;
    spinDir = 1;
}
else if (holdRight)
{
    turn = -1;
    spinDir = -1;
}

if (onGrass)
{
    if (grassTurnCount == 0)
    {
        grassTurn = turn;
        grassTurnCount = grassTurnCountMax;
        
        if (dSpeed != 0)
            instance_create(x, y, o32_FxGrass);
    }
    else if (holdLeft || holdRight)
    {
        grassTurnCount -= 1;
    }
    
    turn = grassTurn;
}

o32_Mas.turnPortrait = turn;
groundLevel = 0;
dSpeedMax = dSpeedMaxTrue;
obscured = false;
var waterway = collision_rectangle(x - 1, y - 1, x + 1, y + 1, o32_dWaterWay, false, false);

if (instance_exists(waterway))
{
    groundLevel = -32;
    
    if (zSpeed < 0 && zHeight < 0 && !instance_position(x, y - zHeight, o32_dWaterWay))
        obscured = true;
    
    if (state != 4)
    {
        with (o32_Mas)
            statePortrait = PORTRAIT_IN_AIR_UP;
        
        if (dSpeed > 0)
            dSpeed = max(dSpeed, 1);
        else
            dSpeed = min(dSpeed, -1);
        
        zSpeed = 1;
        state = STATE_IN_AIR;
    }
}

with (o32_dCurbside)
{
    if (position_meeting(other.x, other.y, id))
        other.groundLevel += 2;
}

if (zHeight == groundLevel && state != 3)
{
    if (place_meeting(x, y, o32_dGrass))
    {
        onGrass = true;
    }
    else
    {
        onGrass = false;
        grassTurnCount = 0;
    }
    
    if (place_meeting(x, y, o32_dDirt))
    {
        if (!onDirt)
        {
            with (o32_Mas)
                scrSfx(soundDirt[scrIRandomRange(0, 2)], 30, false, false);
            
            onDirt = true;
        }
        
        if (dSpeed > 0)
        {
            tRattle = 5;
            yRattleOffset = scrChoose(2, -2);
        }
        
        if (dSpeed >= 2)
            dSpeed *= scrRandomRange(0.5, 0.8);
    }
    else
    {
        onDirt = false;
    }
}
else
{
    onDirt = false;
}

if (state != 4)
    zHeight = clamp(zHeight, groundLevel, 2);

if (state != 4 && zHeight > groundLevel)
    state = STATE_IN_AIR;

if (state == STATE_NORMAL)
{
    if (dSpeed > dSpeedMax)
        dSpeed = max(dSpeed * 0.99, dSpeedMax);
    
    if (sSpeed != 0)
    {
        sSpeed = max(sSpeed - 0.12, 0);
        
        if (sSpeed == 0)
            dirSlide = 0;
    }
    
    if (fire1)
    {
        if (fire2 && dSpeed >= 2 && turn != 0)
        {
            with (o32_Mas)
                scrSfx(soundPlayerDriftLoop, 20, true, false);
            
            tSlide = 0;
            sSpeed = 0;
            dirSlide = 0;
            turnSlide = turn;
            state = STATE_DRIFT;
        }
        else
        {
            brake = true;
        }
    }
    else if (fire2)
    {
        brake = false;
        reverse = false;
        
        with (o32_Mas)
        {
            if (statePortrait == PORTRAIT_REVERSE)
                statePortrait = PORTRAIT_DRIVE;
        }
        
        reverseDly = 8;
        var speedMod = dSpeed / dSpeedMax;
        var accMod = 0.1 - (speedMod * 0.1);
        
        if (dSpeed < dSpeedMax)
        {
            dSpeed += accMod;
            dSpeed = min(dSpeed, dSpeedMax);
        }
    }
    else
    {
        brake = false;
        reverse = false;
        tSlide = 0;
        var tdec = dec;
        
        if (onGrass)
            tdec = dec / 2;
        
        if (dSpeed != 0)
        {
            if ((dSpeed - tdec) > 0)
                dSpeed -= tdec;
            else if ((dSpeed + tdec) < 0)
                dSpeed += tdec;
            
            if (abs(dSpeed) <= tdec)
            {
                dSpeed = 0;
                
                with (o32_Mas)
                {
                    if (statePortrait == PORTRAIT_REVERSE)
                        statePortrait = PORTRAIT_DRIVE;
                }
            }
        }
    }
    
    if (dSpeed <= 0)
    {
        if (global.cheatID != 2)
            turn *= -1;
        
        if (reverseDly > 0)
            reverseDly--;
    }
    
    if (brake)
    {
        if (tSlide < 20)
        {
            tSlide += dSpeed;
        }
        else
        {
            tSlide = 0;
            instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
        }
        
        var brakePow = dec * 3;
        
        if ((dSpeed - brakePow) > 0)
        {
            dSpeed -= brakePow;
        }
        else if (!reverse)
        {
            if (dSpeed > 0)
                dSpeed = 0;
            
            if (reverseDly == 0)
            {
                reverse = true;
                
                with (o32_Mas)
                {
                    if (statePortrait == PORTRAIT_DRIVE)
                        statePortrait = PORTRAIT_REVERSE;
                }
            }
        }
        else if (!fire2)
        {
            dSpeed = max(dSpeed - acc, -2);
        }
    }
    
    if ((turn != 0 || (fire1 && fire2)) && (dSpeed != 0 || fire1))
    {
        if (fire1 && fire2 && dSpeed <= 0.5)
        {
            dSpeed = min(dSpeed + 0.1, 0.5);
            
            with (o32_Mas)
            {
                if (statePortrait == PORTRAIT_DRIVE)
                    statePortrait = PORTRAIT_REVERSE;
            }
            
            if (tBurnout++ >= 3)
            {
                tBurnout = 0;
                instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
            }
            
            dir += (turn * 2);
            dir = scrWrap(dir, 360);
            dirAim -= (angle_difference(dirAim, dir + (90 * turn)) / 4);
            dirAim = scrQuantize(dirAim, 45);
            dirAim = scrWrap(dirAim, 360);
        }
        else
        {
            dir += ((turn * 0.5) + (turn * (abs(dSpeed) * 0.8)));
            dir = scrWrap(dir, 360);
            dirAim = scrQuantize(dir, 45);
            dirAim = scrWrap(dirAim, 360);
        }
    }
    else
    {
        var _angleDelta = angle_difference(dir, dirAim);
        
        if (abs(_angleDelta) > 1)
        {
            dir -= sign(_angleDelta);
            dir = scrWrap(dir, 360);
        }
        else
        {
            dir = dirAim;
        }
    }
    
    dirCam = dirAim;
}
else if (state == STATE_DRIFT)
{
    var exitDrift = false;
    
    if (!fire1 && fire2)
    {
        exitDrift = true;
    }
    else
    {
        if (tSlide < 20)
        {
            tSlide += dSpeed;
        }
        else
        {
            tSlide = 0;
            instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
        }
        
        if (tSlideBrake < 30)
        {
            tSlideBrake++;
        }
        else if (abs(dSpeed) > 0.04)
        {
            if (dSpeed > 0)
                dSpeed -= 0.04;
            else
                dSpeed += 0.04;
        }
        else
        {
            dSpeed = 0;
        }
        
        if (dSpeed > 1.5)
        {
            if (tRattle == 0)
            {
                tRattle = scrIRandomRange(1, 4);
                yRattleOffset = scrIRandomRange(-1, 1);
            }
        }
        else
        {
            exitDrift = true;
        }
        
        var spinAttackInit = false;
        
        if (turnSlide == 1)
        {
            if (turn == 1)
            {
                if (dirSlide < 270)
                    dirSlide += (5 + ((dirSlide > 180) * 5));
                else
                    spinAttackInit = true;
            }
        }
        else if (turn == -1)
        {
            if (dirSlide > -270)
                dirSlide -= (5 + ((dirSlide < -180) * 5));
            else
                spinAttackInit = true;
        }
        
        if (spinAttackInit)
        {
            with (o32_Mas)
                scrSfx(soundPlayerSpinAttack, 50, false, false);
            
            sSpeed = 0;
            dirSlide = 270 * turn;
            spinDir = turn;
            tSpin = 60;
            dDir = scrQuantize(dir, 45);
            state = STATE_SPIN_ATTACK;
        }
        
        var _angleDelta = angle_difference(dir, dirAim);
        
        if (abs(_angleDelta > 1))
        {
            dir -= sign(_angleDelta);
            dir = scrWrap(dir, 360);
        }
        else
        {
            dir = dirAim;
        }
    }
    
    if (exitDrift)
    {
        with (o32_Mas)
            mute(soundPlayerDriftLoop);
        
        tRattle = 0;
        yRattleOffset = 0;
        tSlide = 0;
        tSlideBrake = 0;
        
        if (abs(dirSlide) > 20)
        {
            var _dirPrevious = dir;
            dir = scrWrap(dir + dirSlide, 360);
            dirAim = scrQuantize(dir, 45);
            dirSlide = _dirPrevious;
            sSpeed = dSpeed;
            dSpeed *= 0.2;
        }
        
        state = STATE_NORMAL;
    }
}
else if (state == STATE_SPIN_OUT)
{
    if (abs(dSpeed) > (dec * 2))
    {
        if ((tSpin + dSpeed) < 10)
        {
            tSpin += dSpeed;
        }
        else
        {
            tSpin = 0;
            
            if (spinOut > 0)
            {
                dirAim += (45 * spinDir);
                dirAim = scrWrap(dirAim, 360);
                spinOut--;
            }
        }
        
        if ((dSpeed - (dec * 2)) > 0)
            dSpeed -= (dec * 2);
        else if ((dSpeed + (dec * 2)) < 0)
            dSpeed += (dec * 2);
    }
    else
    {
        dir = dirAim;
        tSpin = 0;
        dSpeed = 0;
        state = STATE_NORMAL;
    }
}
else if (state == STATE_SPIN_ATTACK)
{
    dSpeed = approach(dSpeed, 3, 0.1);
    
    if (tSpin > 30 || (tSpin > 10 && (tSpin % 2) == 0) || (tSpin % 3) == 0)
    {
        dirAim += (45 * spinDir);
        dirAim = scrWrap(dirAim, 360);
    }
    
    if (tSpin-- <= 0 && dirAim == dDir)
    {
        dir = dirAim;
        tSpin = 0;
        state = STATE_NORMAL;
    }
}
else if (state == STATE_IN_AIR)
{
    if (zHeight > groundLevel)
        zSpeed -= 0.2;
    
    zHeight += zSpeed;
    
    if (zSpeed <= -0.5)
    {
        with (o32_Mas)
        {
            if (statePortrait == PORTRAIT_IN_AIR_UP)
                statePortrait = PORTRAIT_IN_AIR_DOWN;
        }
    }
    
    if (zHeight <= groundLevel)
    {
        zHeight = groundLevel;
        
        if (groundLevel == -32)
        {
            if (drownTime == 0)
            {
                with (o32_Mas)
                    scrSfx(soundSplash, 70, false, false);
                
                drowned = true;
                dSpeed = 0;
                sSpeed = 0;
                zSpeed = 0;
                scrInputClear();
                event_user(2);
                
                with (o32_Mas)
                {
                    statePortrait = PORTRAIT_DROWN;
                    stepPortrait = 0;
                    tPortrait = 0;
                }
                
                if (!obscured)
                {
                    with (scrFX(s32_SlimeSplash, 0.2, x, y - groundLevel))
                    {
                        hspeed = 0.5;
                        vspeed = -0.5;
                    }
                    
                    with (scrFX(s32_SlimeSplash, 0.2, x, y - groundLevel))
                    {
                        hspeed = -0.5;
                        vspeed = -0.5;
                        image_xscale = -1;
                    }
                    
                    with (scrFX(s32_SlimeSplash, 0.2, x, y - groundLevel))
                    {
                        hspeed = 0.5;
                        vspeed = 0.2;
                    }
                    
                    with (scrFX(s32_SlimeSplash, 0.2, x, y - groundLevel))
                    {
                        hspeed = -0.5;
                        vspeed = 0.2;
                        image_xscale = -1;
                    }
                }
            }
            
            drownTime++;
            
            if (life > 0 && drownTime == 100)
            {
                state = STATE_NORMAL;
                
                with (o32_Mas)
                    statePortrait = PORTRAIT_DRIVE;
                
                drowned = false;
                drownTime = 0;
                tIframes = 60;
                tDamaged = tIframes;
                dSpeed = 0.5;
                groundLevel = 0;
                zHeight = 32;
                xx = returnPosx;
                yy = returnPosy;
                x = xx;
                y = yy;
                dirAim = returnPosDir;
                dir = returnPosDir;
                instance_create(x, y - zHeight - 8, o32_RespawnDrone);
            }
        }
        else
        {
            zSpeed = floor(zSpeed * -0.25);
            
            if (zSpeed != 0)
            {
                with (o32_Mas)
                {
                    if (statePortrait == PORTRAIT_IN_AIR_DOWN)
                        statePortrait = PORTRAIT_IN_AIR_UP;
                }
            }
            else
            {
                with (o32_Mas)
                {
                    if (statePortrait != PORTRAIT_REVERSE)
                        statePortrait = PORTRAIT_DRIVE;
                }
                
                state = STATE_NORMAL;
            }
        }
    }
}

var xsp = lengthdir_x(dSpeed, dir) + lengthdir_x(sSpeed, dirSlide);
var ysp = lengthdir_y(dSpeed, dir) + lengthdir_y(sSpeed, dirSlide);
scrMovX(xsp);
scrMovY(ysp);

if (dSpeed > 0)
{
    if (place_meeting(xx + xsp, yy, oBlockPar))
        event_user(0);
    
    if (place_meeting(xx, yy + ysp, oBlockPar))
        event_user(1);
}

if (state == STATE_NORMAL)
    image_index = round(dirAim / 45);
else if (state == STATE_DRIFT)
    image_index = round(scrWrap(dirAim + dirSlide, 360) / 45);
else
    image_index = round(dirAim / 45);

if (!death && !drowned && zHeight == groundLevel)
{
    var checky = instance_place(x, y, o32_CPoint);
    
    if (instance_exists(checky))
    {
        if (checky.active == 1)
        {
            if (checky.num == 0)
            {
                checky.active = 0;
                dSpeed = 0;
                active = false;
                scrInputClear();
                
                with (o32_Mas)
                {
                    if (!endTrig)
                        tDayEnd = 0;
                    
                    statePortrait = PORTRAIT_VICTORY;
                    returnToBase = false;
                    endTrig = true;
                }
            }
            else
            {
                with (o32_Mas)
                    scrSfx(soundMakeDelivery, 70);
                
                repeat (5)
                {
                    with (instance_create(x, y, o32_FxOnion))
                    {
                        destx = checky.x + 16 + scrIRandomRange(-8, 8);
                        desty = checky.y + 16 + scrIRandomRange(-8, 8);
                    }
                }
                
                life = lifeMax;
                lifeCharge = 0;
                lifeCharging = false;
                
                with (checky)
                    scr32_Checkpoint(false);
                
                with (o32_Mas)
                {
                    statePortrait = PORTRAIT_DELIVERY;
                    tPortrait = 0;
                    var _onionsToAdd = 1;
                    onionsDelivered[dayNumber] = min(onionsDelivered[dayNumber] + _onionsToAdd, 63);
                    
                    if (onionsDelivered[dayNumber] == 5)
                    {
                        var _secondsToAdd = TIMER_BONUS_FINAL;
                        generalTimer = max(generalTimer - (60 * _secondsToAdd), 0);
                    }
                    else if (onionsDelivered[dayNumber] < 5)
                    {
                        var _secondsToAdd = TIMER_BONUS_DROPOFF;
                        generalTimer = max(generalTimer - (60 * _secondsToAdd), 0);
                    }
                    
                    event_user(USER_UPDATE_HUD_TIMER);
                }
            }
        }
    }
    
    var ramp = instance_place(x, y, o32_Ramp);
    
    if (instance_exists(ramp) && abs(dSpeed) > 1)
    {
        var dirRef = dirAim;
        
        if (dSpeed < 0)
            dirRef = scrWrap(dirRef + 180, 360);
        
        if (abs(angle_difference(dirRef, ramp.dir)) <= 45)
        {
            zSpeed = abs(dSpeed * 1.5);
            zSpeed = min(zSpeed, 4.5);
            sSpeed = 0;
            
            with (o32_Mas)
            {
                if (other.zSpeed < 4)
                    scrSfx(soundPlayerJumpSmall, 50, false, false);
                else
                    scrSfx(soundPlayerJumpBig, 50, false, false);
                
                statePortrait = PORTRAIT_IN_AIR_UP;
            }
            
            state = STATE_IN_AIR;
        }
    }
    
    if (place_meeting(x, y, o32_Slime))
    {
        if (state != 2)
        {
            if (dSpeed > 1)
            {
                with (o32_Mas)
                    scrSfx(soundSpinOut, 25, false, false);
                
                sSpeed = 0;
                tSpin = 60;
                spinOut = 30;
                
                if (turn == 0)
                    spinDir = scrChoose(1, -1);
                else
                    spinDir = turn;
                
                state = STATE_SPIN_OUT;
            }
            else
            {
                dSpeed = min(dSpeed, 0.5);
            }
        }
    }
    
    var hydrant = instance_place(x, y, o32_Hydrant);
    
    if (instance_exists(hydrant))
    {
        with (o32_Mas)
        {
            scrSfx(soundPlayerJumpSmall, 40, false, false);
            statePortrait = PORTRAIT_IN_AIR_UP;
        }
        
        with (hydrant)
            event_user(USER_GET_BUSTED);
        
        dir += scrIRandomRange(-30, 30);
        dir = scrWrap(dir, 360);
        dirAim = scrQuantize(dir, 45);
        xsp = lengthdir_x(dSpeed, dir) + lengthdir_x(sSpeed, dirSlide);
        ysp = lengthdir_y(dSpeed, dir) + lengthdir_y(sSpeed, dirSlide);
        dSpeed += scrRandomRange(-0.2, 0.2);
        dSpeed = clamp(dSpeed, -1, 1);
        zSpeed = 2;
        state = STATE_IN_AIR;
    }
    
    var bush = instance_place(x, y, o32_Bush);
    
    if (instance_exists(bush))
    {
        if (!bush.destroyed)
        {
            with (o32_Mas)
            {
                scrSfx(soundBushBreak, 40, false, false);
                statePortrait = PORTRAIT_BONK;
                tPortrait = 0;
            }
            
            dSpeed *= 0.65;
            sSpeed *= 0.65;
            zSpeed *= -1;
            tCollisionShakeX = 5;
            tCollisionShakeY = 5;
            
            with (bush)
                event_user(USER_GET_HIT);
        }
    }
    
    var hblock = instance_place(x, y, o32_HazardBlock);
    
    if (instance_exists(hblock))
    {
        if (!hblock.destroyed)
        {
            if (tIframes == 0)
            {
                with (o32_Mas)
                    scrSfx(soundBlockBreak, 50, false, false);
                
                dSpeed = sign(dSpeed) * -2;
                sSpeed = 0;
                zSpeed = 2;
                event_user(2);
                
                with (hblock)
                    event_user(USER_GET_HIT);
                
                state = STATE_IN_AIR;
            }
        }
    }
    
    var dude = instance_place(x, y, o32_Dude);
    
    if (instance_exists(dude))
    {
        var _zombieHit = false;
        var _xNudge = 0;
        var _yNudge = 0;
        
        with (dude)
        {
            if (zombieMode)
            {
                _zombieHit = true;
                _xNudge = sign(x - other.x) * 1;
                _yNudge = sign(y - other.y) * 1;
            }
            
            var _fx = scrFX(s32_Dude01dead, 0.01, x, y);
            _fx.depth = 100;
            instance_destroy();
        }
        
        if (_zombieHit)
        {
            scrMovX(_xNudge);
            scrMovY(_yNudge);
            dSpeed *= 0.6;
            tRattle = scrIRandomRange(1, 4);
            yRattleOffset = scrChoose(-1, 1);
        }
    }
    
    var _wave = instance_place(x, y, o32_WaveCrash);
    
    if (instance_exists(_wave))
    {
        scrMovX(lengthdir_x(3, _wave.direction));
        scrMovY(lengthdir_y(3, _wave.direction));
    }
}

var enemy = instance_place(x, y, o32__enemyPar);

if (!instance_exists(enemy))
    enemy = instance_place(x, y, o32_eOnionMonster);

if (instance_exists(enemy))
{
    if (abs(enemy.zHeight - zHeight) <= 8 && tIframes == 0)
    {
        if (enemy.dealDamage && state != 3)
        {
            if (enemy.damagePlayerSound)
            {
                with (o32_Mas)
                    scrSfx(soundPlayerDamage, 50);
            }
            
            event_user(2);
            zSpeed *= -1;
            dSpeed *= 0.65;
            sSpeed *= 0.65;
        }
        
        with (enemy)
        {
            if (takeDamage)
            {
                with (o32_Mas)
                    scrSfx(soundEnemyExplosion[scrIRandomRange(0, 2)], 70);
                
                event_user(0);
            }
            else
            {
                target = other.id;
                xVel = lengthdir_x(3, point_direction(other.x, other.y, x, y));
                yVel = lengthdir_y(3, point_direction(other.x, other.y, x, y));
            }
        }
    }
}

xx = scrWrap(xx, 5120);
yy = scrWrap(yy, 5120);
x = scrWrap(x, 5120);
y = scrWrap(y, 5120);
var _powerup = instance_place(x, y, o32_Powerup);

if (instance_exists(_powerup))
{
    if (!_powerup.collected)
    {
        var _zDelta = abs(_powerup.zHeight - zHeight);
        
        if (_zDelta < 12)
        {
            with (o32_Mas)
                scrSfx(soundPowerup, 70);
            
            with (_powerup)
                event_user(USER_GET_COLLECTED);
        }
    }
}

if (place_meeting(x, y, oBlockPar))
{
    life = 0;
    event_user(2);
}

if (death)
{
    tDeath++;
    
    if (!drowned && (tDeath % 10) == 0)
    {
        var fx = scrFX(s32_FxFire, 1/3, x + scrIRandomRange(-6, 6), y + scrIRandomRange(-6, 6));
        fx.depth = -15;
    }
    
    if (tDeath >= 160)
    {
        with (o32_Mas)
        {
            muteBGM();
            scrSfx(soundPlayerDie2, 80);
            statePortrait = PORTRAIT_STATIC;
            stepPortrait = 0;
            tPortrait = 0;
            
            if (dayEvent == EVENT_NOTHING)
                event0 += 1;
            else if (dayEvent == EVENT_RAIN)
                event1 += 1;
            else if (dayEvent == EVENT_INVASION)
                event2 += 1;
            else if (dayEvent == EVENT_ZOMBIES)
                event3 += 1;
            else if (dayEvent == EVENT_ONION_MONSTER)
                event4 += 1;
            else if (dayEvent == EVENT_MAFIA_RAMPAGE)
                event5 += 1;
            else if (dayEvent == EVENT_FLOODING)
                event6 += 1;
            
            scr32_GamestateSet(GAMESTATE_DEATH);
        }
        
        instance_destroy();
    }
}

global.solutionState = false;

if (onGrass && dSpeed == 0)
    global.solutionState = true;
