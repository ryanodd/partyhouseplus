if (!verify(o47_Control))
    exit;

scrGetInputBoth();

if (invincible > 0)
    invincible--;

if (hp <= 0)
{
    with (o47_Control)
        alarm[0]++;
    
    if (hp-- <= -120)
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        if (credit > 0)
        {
            with (o47_Control)
                scrSfx(soundPlayerRespawn, 80);
            
            if (!o47_Control.godMode)
            {
                credit--;
                levelmiss++;
                totalmiss++;
            }
            
            with (o47_Control)
                alarm[0] += 180;
            
            scr47CleanHazard();
            x = 0;
            y = 96;
            xx = x;
            yy = y;
            event_user(1);
            invincible = 180;
            driftgrade = 3;
            driftgauge = 320;
            pdriftgauge = driftgauge;
            xsp = 7;
            ysp = -1.5;
            exit;
        }
        else if (fire2pressed)
        {
            scrSaveGame(0);
            scrHighscore(47, pscore, -1);
            scrExitToTitleScreen();
            exit;
        }
    }
}

var _pdriftgrade = driftgrade;

if (driftgauge > gauge2)
    driftgrade = 3;
else if (driftgauge > gauge1)
    driftgrade = 2;
else
    driftgrade = 1;

if (_pdriftgrade < driftgrade)
{
    if (!opening && !noControl)
    {
        if (driftgrade == 2)
        {
            with (o47_Control)
                scrSfx(soundPlayerDriftUp1, 70);
        }
        else
        {
            with (o47_Control)
                scrSfx(soundPlayerDriftUp2, 70);
        }
        
        var _text = instance_create(x, y, o47_ChargeText);
        _text.image_index = driftgrade - 1;
    }
    
    driftgauge += 30;
}
else if (_pdriftgrade > driftgrade)
{
    if (!noControl)
    {
        with (o47_Control)
            scrSfx(soundPlayerDriftDown, 70);
        
        var _text = instance_create(x, y, o47_ChargeText);
        _text.image_index = 3;
    }
    
    driftgauge -= 30;
}

if (hp > 0)
{
    var _grounded;
    
    if (yy >= groundlevel)
        _grounded = true;
    else
        _grounded = false;
    
    if (!global.attractMode)
    {
        if (!coopEnabled && global.numPlayers == 2)
        {
            coopEnabled = 1;
        }
        else if (!coopEnabled && !noControl && !opening && (bFire1pressed[1] || bFire2pressed[1]))
        {
            with (o47_Control)
                scrSfx(sound2PJoin, 80);
            
            coopEnabled = 1;
            global.numPlayers = 2;
        }
    }
    
    A = holdRight;
    B = holdLeft;
    
    if (coopEnabled)
    {
        holdUp = bHoldUp[1];
        holdDown = bHoldDown[1];
        holdLeft = bHoldLeft[1];
        holdRight = bHoldRight[1];
        pressUp = bPressUp[1];
        pressDown = bPressDown[1];
        pressLeft = bPressLeft[1];
        pressRight = bPressRight[1];
        fire1 = bFire1[1];
        fire2 = bFire2[1];
        fire1pressed = bFire1pressed[1];
        fire2pressed = bFire2pressed[1];
        fire1released = bFire1released[1];
        fire2preseased = bFire2released[1];
    }
    
    if (o47_Control.ending > 0)
        xx = approach(xx, room_width / 2, 0.5);
    
    if (noControl)
    {
        A = 0;
        B = 0;
        holdUp = 0;
        holdDown = 0;
        holdLeft = 0;
        holdRight = 0;
        shoot = 0;
    }
    
    if (opening)
    {
        if (openingtimer == 0)
        {
            with (o47_Control)
                scrSfx(soundPlayerSkidLoop, 50, true);
        }
        
        openingtimer++;
        A = 0;
        B = 1;
        
        if (openingtimer > openingtime)
        {
            scrBGM(bgm47_stingStart, false);
            
            with (o47_Control)
                mute(soundPlayerSkidLoop);
            
            opening = false;
        }
    }
    
    if (_grounded && !invincible)
    {
        if (place_meeting(x, y, o47___pDamage))
        {
            if (credit == 0)
                muteBGM();
            
            with (o47_Control)
                scrSfx(soundPlayerDie, 80);
            
            var _fx = scrFX(s47_Explosion, 1/3, x, y);
            _fx.hspeed = -3;
            _fx.depth = -50;
            hp -= 1;
            invincible = 120;
        }
    }
    
    drift = 0;
    
    if (!B && A)
        xsp = approach(xsp, accelMax, accelRate);
    
    if (B)
    {
        if (xx > 32)
        {
            image_speed = 0.5;
            
            if (global.cheatID != 2)
                drift = 1;
            
            if (xsp > 0)
                xsp = approach(xsp, deccelMax, deccelRate + staticFric);
            else
                xsp = approach(xsp, deccelMax, deccelRate);
            
            if (_grounded)
                image_index = min(image_index, 2);
            
            driftframe--;
            
            if (driftframe <= 0)
            {
                driftframe = 2;
                driftflash *= -1;
            }
        }
    }
    else
    {
        xsp = approach(xsp, 0, staticFric);
        driftflash = 1;
    }
    
    if (xx < 32 && xsp < 0)
        xsp = 0;
    
    if (xx > (room_width - 32) && xsp > 0)
        xsp = 0;
    
    ysp += ugrav;
    
    if ((yy + ysp) > groundlevel)
    {
        yy = groundlevel;
        
        if (ysp > 1)
        {
            with (o47_Control)
                scrSfx(soundPlayerBounce, 80, false, false);
            
            ysp *= -0.4;
            var _fx = scrFX(s47_drifting, 1, x + 3, y);
            _fx.depth = -100;
            _fx = scrFX(s47_drifting, 1, x - 8, y - 6);
            _fx.depth = -100;
        }
        else
        {
            ysp = 0;
        }
    }
    
    xx += xsp;
    yy += ysp;
    x = round(xx);
    y = round(yy);
    
    if (!opening && !noControl)
        event_user(0);
    
    if (invincible > 0)
    {
        invincibleflash += sign(invincibleflash);
        
        if (abs(invincibleflash) >= 3)
            invincibleflash = sign(invincibleflash) * -1;
    }
    else
    {
        invincibleflash = -1;
    }
    
    if (!_grounded)
    {
        if (sprite_index != s47_PlayerAirSpin)
            image_index = 0;
        
        if ((groundlevel - y) > 10)
        {
            image_speed = 0.25;
        }
        else
        {
            image_speed = 0;
            
            if (image_index > 1)
                image_index++;
        }
        
        sprite_index = s47_PlayerAirSpin;
    }
    else
    {
        if (!B && A)
        {
            sprite_index = s47_Player;
            image_speed = 0.2;
        }
        
        if (drift)
        {
            if (sprite_index != s47_PlayerBrake)
            {
                sprite_index = s47_PlayerBrake;
                image_index = 0;
            }
        }
        else
        {
            sprite_index = s47_Player;
            image_speed = 0.2;
            
            if (xsp == 0)
            {
                if (abs(o47_Control.roadspeed) < 0.05)
                    image_index = 0;
            }
        }
    }
}

for (var i = 2; i > 0; i--)
{
    var ii = i - 1;
    xTrail[i] = xTrail[ii] - (2 * i) - i;
    yTrail[i] = yTrail[ii];
    trailIndex[i] = trailIndex[ii];
    trailDrift[i] = trailDrift[ii];
    trailFlash[i] = trailFlash[ii];
}

xTrail[0] = x;
yTrail[0] = y;
trailDrift[0] = drift;
trailIndex[0] = image_index;
trailFlash[0]++;

if (trailFlash[0] > 5)
    trailFlash[0] = -1;
