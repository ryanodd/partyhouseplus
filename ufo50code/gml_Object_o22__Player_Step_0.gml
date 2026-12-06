if (ai)
    scr22_AI();
else
    scrGetInput(player);

if (instance_exists(o22_Ball))
{
    sfxEmphasis = false;
    
    if (faceDir == RIGHT && o22_Ball.x < (camera_get_view_x(view_get_camera(0)) + HALF_COURT_X))
        sfxEmphasis = true;
    else if (faceDir == LEFT && o22_Ball.x > (camera_get_view_x(view_get_camera(0)) + HALF_COURT_X))
        sfxEmphasis = true;
}

resistShake = max(0, abs(resistShake) - 0.5);

if ((floor(abs(resistShake)) % 2) == 0)
    resistShake = -abs(resistShake);
else
    resistShake = abs(resistShake);

if (state == STATE_INACTIVE || state == STATE_POSE)
{
    speed = 0;
    resist = 0;
    weaponTapTimer = 0;
    z = 0;
    stopped = 0;
    currSpeed = 0;
    rollTimer = 0;
    targetX = camera_get_view_x(view_get_camera(0)) + startX[team];
    targetY = camera_get_view_y(view_get_camera(0)) + startY + (AIZone * 32);
    xVel = 0;
    yVel = 0;
    slashType = SLASH_NORMAL;
    aiForward = false;
}
else if (state == STATE_AUTO_SLASH)
{
    speed = 0;
    currSpeed = 0;
    z = 0;
    rollTimer = 0;
    xVel = 0;
    yVel = 0;
    
    if (verify(o22_Ball))
    {
        if (o22_Ball.stopped == 0 && point_distance(x, y, o22_Ball.x, o22_Ball.y) <= 64)
        {
            mute(sfx_chain00);
            scr22_SwitchState(STATE_ACTIVE);
            chargeCount = 0.2;
            slashing = SLASH_TIME;
            var slash = scr22_CreateSlash(num, SLASH_AUTO, x, y, faceDir);
            
            if (verify(slash))
            {
                slash.up = holdUp;
                slash.down = holdDown;
                slash.left = holdLeft;
                slash.right = holdRight;
            }
            
            with (o22_iChainHook)
            {
                if (owner == other.id)
                    instance_destroy();
            }
        }
    }
    
    var noHook = true;
    
    with (o22_iChainHook)
    {
        if (owner == other.id)
            noHook = false;
    }
    
    if (noHook)
        scr22_SwitchState(STATE_ACTIVE);
}
else if (state == STATE_BALL_DEADLOCK)
{
    speed = 0;
    z = 0;
    rollTimer = 0;
    xVel = 0;
    yVel = 0;
    chargeCount = 0;
    
    with (o22_BallFake)
        instance_destroy();
    
    if (!ai && global.g22_weaponTap)
        weaponTapTimer = -64;
    
    with (o22_Ball)
    {
        hspeed *= 0.8;
        vspeed = 0;
        other.x = clamp(other.x + hspeed, camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_x(view_get_camera(0)) + 384) - 16);
        x = other.x + (other.faceDir * 16);
        y = clamp(other.y + 12, camera_get_view_y(view_get_camera(0)) + 40, camera_get_view_y(view_get_camera(0)) + 191);
        xprevious = x;
        yprevious = y;
        z = 8;
        stopped = 10;
    }
    
    if (fire1pressed && resist < 16)
    {
        mute(sfx_crash00);
        
        if (!ai)
            scrSfx(sfx_grind00, 70);
        else
            scrSfx(sfx_grind00, 70, false, false);
        
        resist++;
        
        if ((abs(resistShake) % 2) == 0)
            resistShake = -4;
        else
            resistShake = 4;
        
        alarm[1] = max(20 - (resist * 2), 2);
        instance_create(o22_Ball.x + scrIRandomRange(-4, 4), o22_Ball.y + scrIRandomRange(-4, 4), oFX_Pow);
    }
}
else if (state == STATE_STUNNED)
{
    weaponTapTimer = 0;
    stopped = 0;
    
    with (o22_iChainHook)
    {
        if (owner == other.id)
            instance_destroy();
    }
    
    if (z > 0)
    {
        z += zVel;
        
        if (zVel > -3)
            zVel -= 0.5;
    }
    else
    {
        z = 0;
        xVel = 0;
    }
    
    x += xVel;
    
    if (stunCount > 0)
    {
        stunCount -= 1;
    }
    else if (z == 0)
    {
        scr22_SwitchState(STATE_ACTIVE);
        sprite_index = sprStand;
        stunSprite = true;
    }
    
    if (faceDir == RIGHT)
    {
        if ((x + xVel) < (camera_get_view_x(view_get_camera(0)) + 8))
        {
            x = camera_get_view_x(view_get_camera(0)) + 8;
            xVel = 0;
        }
    }
    else if ((x + xVel) > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
    {
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
        xVel = 0;
    }
}
else if (state == STATE_RESET)
{
    if (abs(x - (camera_get_view_x(view_get_camera(0)) + startX[team])) > 4 || abs(y - (camera_get_view_y(view_get_camera(0)) + startY + (AIZone * 32))) > 4)
    {
        move_towards_point(camera_get_view_x(view_get_camera(0)) + startX[team], camera_get_view_y(view_get_camera(0)) + startY + (AIZone * 32), 2);
    }
    else
    {
        speed = 0;
        scr22_SwitchState(STATE_INACTIVE);
    }
}
else if (state == STATE_ACTIVE)
{
    if (o22_Game.state == o22_Game.STATE_VICTORY)
        exit;
    
    switch (statMoveSpeed)
    {
        case 1:
            speedMax = 2;
            break;
        
        case 2:
            speedMax = 3;
            break;
        
        case 3:
            speedMax = 4;
            break;
        
        default:
            speedMax = statMoveSpeed + 1;
            break;
    }
    
    speedMax *= global.g22_speed;
    
    if (ai && aiLevel < 0)
        speedMax *= (1 + (aiLevel / 20));
    
    if (stopped)
    {
        speed = 0;
        xVel = 0;
        yVel = 0;
        currSpeed = 0;
        stopped--;
        exit;
    }
    
    if (z > 0 && zVel > -3)
        zVel -= 0.3;
    
    z = max(z + zVel, 0);
    
    if (z <= 0)
    {
        z = 0;
        zAcc = 0.3;
        
        if (zVel < 0)
            zVel = -zVel * 0.5;
        
        if (abs(zVel) <= 0.5)
            zVel = 0;
    }
    
    if (rollTimer == 0)
    {
        xVel = 0;
        yVel = 0;
    }
    
    if ((rollTimer == 0 || dodgeType == 2) && !slashing)
    {
        if (rollTimer > 0)
            currSpeed = 0.8;
        
        if (holdUp)
        {
            currSpeed = approach(currSpeed, speedMax, acc);
            yVel -= currSpeed;
            direction = 90;
        }
        else if (holdDown)
        {
            currSpeed = approach(currSpeed, speedMax, acc);
            yVel += currSpeed;
            direction = 270;
        }
        
        if (holdLeft)
        {
            currSpeed = approach(currSpeed, speedMax, acc);
            xVel -= currSpeed;
            direction = 180;
        }
        else if (holdRight)
        {
            currSpeed = approach(currSpeed, speedMax, acc);
            xVel += currSpeed;
            direction = 0;
        }
        
        if (!holdUp && !holdDown && !holdLeft && !holdRight)
            currSpeed = 0;
        
        if ((sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
        {
            xVel *= sqrt(0.5);
            yVel *= sqrt(0.5);
        }
    }
    
    if (faceDir == RIGHT)
    {
        if ((x + xVel) < (camera_get_view_x(view_get_camera(0)) + 8))
        {
            x = camera_get_view_x(view_get_camera(0)) + 8;
            xVel = 0;
            rollTimer = min(rollTimer, round(rollTimerMax / 2));
        }
        
        if ((x + xVel) > (camera_get_view_x(view_get_camera(0)) + 232))
        {
            x = camera_get_view_x(view_get_camera(0)) + 232;
            xVel = 0;
            rollTimer = min(rollTimer, round(rollTimerMax / 2));
        }
    }
    else
    {
        if ((x + xVel) > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
        {
            x = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
            xVel = 0;
            rollTimer = min(rollTimer, round(rollTimerMax / 2));
        }
        
        if ((x + xVel) < (camera_get_view_x(view_get_camera(0)) + 152))
        {
            x = camera_get_view_x(view_get_camera(0)) + 152;
            xVel = 0;
            rollTimer = min(rollTimer, round(rollTimerMax / 2));
        }
    }
    
    if (instance_place(x, y + yVel, obj_floor))
    {
        yVel = 0;
        rollTimer = min(rollTimer, round(rollTimerMax / 2));
    }
    
    if (slashing)
    {
        xVel = approach(xVel, 0, 0.5);
        yVel = approach(yVel, 0, 0.5);
    }
    
    x += xVel;
    y += yVel;
    weaponTapTimer = approach(weaponTapTimer, 0, 1);
    
    if (slashing)
        slashing--;
    
    if (ammo >= 6)
        chargeCountMax = round(chargeCountMaxBase * 0.6);
    else if (ammo >= 4)
        chargeCountMax = round(chargeCountMaxBase * 0.8);
    else
        chargeCountMax = chargeCountMaxBase;
    
    var _special = false;
    
    if ((ai || !global.g22_weaponTap) && fire1 && fire2 && chargeCount == 0)
        _special = true;
    
    if (!ai && fire1pressed && global.g22_weaponTap && weaponTapTimer > 0 && weaponTapTimer < 12)
        _special = true;
    
    if (_special && ammo > 0 && rollTimer == 0)
    {
        with (o22_Slash)
        {
            if (slashFrom == other.id)
            {
                visible = false;
                instance_destroy();
            }
        }
        
        slashing = SLASH_TIME;
        scr22_AmmoChange(-1);
        var projectile = scr22_CreateSpecial(num, x, y, faceDir);
        
        if (verify(projectile))
        {
            projectile.up = holdUp;
            projectile.down = holdDown;
            projectile.left = holdLeft;
            projectile.right = holdRight;
        }
    }
    else if ((fire1pressed || (!fire1 && chargeCount >= chargeCountMax && ammo <= 1)) && !slashing)
    {
        if (!ai && global.g22_weaponTap)
            weaponTapTimer = 12;
        
        if (fire1pressed)
            chargeCount = 0.2;
        
        slashing = SLASH_TIME;
        
        if (rollTimer == 0)
        {
            xVel = 0;
            yVel = 0;
        }
        else
        {
            xVel = lengthdir_x(rollSpeed, point_direction(x, y, x + xVel, y + yVel));
            yVel = lengthdir_y(rollSpeed, point_direction(x, y, x + xVel, y + yVel));
        }
        
        var slash = scr22_CreateSlash(num, SLASH_NORMAL, x, y, faceDir);
        
        if (chargeCount >= chargeCountMax)
        {
            scrSfx(sfx_nope02, 60);
            chargeCount = 0;
        }
        
        if (verify(slash))
        {
            slash.up = holdUp;
            slash.down = holdDown;
            slash.left = holdLeft;
            slash.right = holdRight;
        }
    }
    else if (fire1)
    {
        if (ammo > 1)
        {
            var _chargeammo = floor(ammo / 2);
            
            if (chargeCount > 0 && chargeCount < (chargeCountMax * _chargeammo))
            {
                if (chargeCount < 1)
                    chargeCount = min(chargeCount + 0.2, _chargeammo * chargeCountMax);
                else
                    chargeCount = min(chargeCount + 1, _chargeammo * chargeCountMax);
                
                if (chargeCount == chargeCountMax)
                {
                    scrSfx(sfx_land00, 51);
                    tBlink = 0;
                    blinkToggle = true;
                    blinkToggleCount = 0;
                }
            }
        }
    }
    else if (chargeCount >= chargeCountMax)
    {
        if (ammo > 1)
        {
            slashing = SLASH_TIME;
            blinkToggle = false;
            var slash = scr22_CreateSlash(num, true, x, y, faceDir);
            
            if (verify(slash))
            {
                slash.up = holdUp;
                slash.down = holdDown;
                slash.left = holdLeft;
                slash.right = holdRight;
                slash.chargeCount = chargeCount div chargeCountMax;
            }
            
            chargeCount = 0;
            scr22_AmmoChange(-2);
        }
        else
        {
            chargeCount = 0;
        }
    }
    else
    {
        if (chargeCount > 0)
            chargeCount = max(chargeCount - 2, 0);
        
        blinkToggle = false;
    }
    
    if (rollTimer)
        rollTimer--;
    
    var _doroll = false;
    
    if (fire2pressed && (holdUp || holdDown || holdLeft || holdRight))
        _doroll = true;
    else if ((pressUp || pressDown || pressLeft || pressRight) && fire2)
        _doroll = true;
    
    if (_doroll && !slashing && rollTimer == 0)
    {
        if (dodgeType == 0 || dodgeType == 2 || (dodgeType == 1 && !holdUp && !holdDown))
        {
            if (num == 2)
            {
                if (!sfxEmphasis)
                    scrSfx(sfx_roll01, 25);
                else
                    scrSfx(sfx_roll01, 45);
            }
            else if (!sfxEmphasis)
            {
                scrSfx(sfx_roll00, 25);
            }
            else
            {
                scrSfx(sfx_roll00, 45);
            }
            
            rollTimer = rollTimerMax;
            
            if (holdUp)
                yVel = -rollSpeed;
            else if (holdDown)
                yVel = rollSpeed;
            
            if (holdLeft)
                xVel = -rollSpeed;
            else if (holdRight)
                xVel = rollSpeed;
            
            if ((sqr(xVel) + sqr(yVel)) > sqr(rollSpeed))
            {
                xVel *= sqrt(0.5);
                yVel *= sqrt(0.5);
            }
        }
        else if (dodgeType == 1)
        {
            slashing = SLASH_TIME;
            
            if (holdUp || holdDown)
            {
                var slash = scr22_CreateSlash(num, false, x, y, faceDir);
                
                if (verify(slash))
                {
                    if (holdUp)
                    {
                        slash.image_angle = 90;
                        slash.y = y - 24;
                        slash.depth = depth + 1;
                    }
                    
                    if (holdDown)
                    {
                        slash.image_angle = 270;
                        slash.y = y + 24;
                    }
                    
                    slash.x = x;
                    slash.followPlayer = false;
                    slash.image_xscale = 0.75;
                    slash.vspeed = yVel;
                    slash.up = holdUp;
                    slash.down = holdDown;
                    slash.left = holdLeft;
                    slash.right = holdRight;
                }
            }
        }
        else if (dodgeType == 3)
        {
            var _b = false;
            
            with (oFX_TimedSprite)
            {
                if (sprite_index == other.sprLose && !flicker)
                    _b = true;
            }
            
            if (_b)
                exit;
            
            if (!sfxEmphasis)
                scrSfx(sfx_die01, 25, false, false);
            else
                scrSfx(sfx_die01, 45, false, false);
            
            var _dir = -1;
            
            if (holdUp)
                _dir = 90;
            
            if (holdDown)
                _dir = 270;
            
            if (holdLeft)
            {
                if (_dir == -1)
                    _dir = 180;
                else
                    _dir -= (angle_difference(_dir, 180) * 0.5);
            }
            
            if (holdRight)
            {
                if (_dir == -1)
                    _dir = 0;
                else
                    _dir -= (angle_difference(_dir, 0) * 0.5);
            }
            
            var _nearestBall = instance_nearest(x + lengthdir_x(64, _dir), y + lengthdir_y(64, _dir), o22_Ball);
            var reps;
            
            if (instance_exists(_nearestBall))
            {
                var dirToBall = point_direction(x, y, _nearestBall.x, _nearestBall.y);
                var distToBall = point_distance(x, y, _nearestBall.x, _nearestBall.y) - (abs(angle_difference(_dir, dirToBall)) / 10);
                reps = (abs(angle_difference(_dir, dirToBall)) > 90) ? 64 : min(64, distToBall);
            }
            else
            {
                reps = 64;
            }
            
            repeat (reps)
            {
                if (!place_meeting(x + lengthdir_x(1, _dir), y + lengthdir_y(1, _dir), o22__Wall) && x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384))
                {
                    x += lengthdir_x(1, _dir);
                    y += lengthdir_y(1, _dir);
                }
                else
                {
                    break;
                }
            }
            
            var _ballColl = instance_place(x, y, o22_Ball);
            
            if (verify(_ballColl))
            {
                if (faceDir == LEFT)
                    x = min(_ballColl.x + 16, (camera_get_view_x(view_get_camera(0)) + 384) - 16);
                
                if (faceDir == RIGHT)
                    x = max(_ballColl.x - 16, camera_get_view_x(view_get_camera(0)) + 16);
            }
            
            if (point_distance(x, y, xprevious, yprevious) > 16)
            {
                with (instance_create(xprevious, yprevious, oFX_TimedSprite))
                {
                    sprite_index = other.sprLose;
                    alarm[0] = 20;
                    flicker = false;
                    depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
                }
                
                with (instance_create(xprevious, yprevious, oFX_TimedSprite))
                {
                    sprite_index = other.sprLose;
                    alarm[0] = 40;
                    flicker = true;
                    depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
                }
                
                with (instance_create(xprevious - 8, yprevious - 8, o22__Wall))
                {
                    sprite_index = sFloor;
                    alarm[0] = 30;
                    depth = other.depth - 1;
                }
                
                with (instance_create(xprevious - 8, yprevious, o22__Wall))
                {
                    sprite_index = sFloor;
                    alarm[0] = 30;
                    depth = other.depth - 1;
                }
            }
            
            var _d = scrIRandom(360);
            
            for (var i = 0; i < 4; i++)
            {
                with (instance_create(x, y, oFX_CloudPuff))
                {
                    direction = (i * 90) + _d;
                    speed = 2;
                }
            }
        }
    }
}
