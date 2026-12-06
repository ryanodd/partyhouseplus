function scr07_PlayerHandleMovement()
{
    var fric, accel;
    
    if (on_ground)
    {
        accel = S_RUN_ACCEL;
        fric = S_RUN_FRIC;
        max_hspd = S_MAX_H;
        headBonk = false;
    }
    else
    {
        accel = S_AIR_ACCEL;
        fric = S_AIR_FRIC;
        max_hspd = S_MAX_H_AIR;
    }
    
    if (headBonk)
    {
        var _x = x;
        x += hspd;
        
        if (flip)
        {
            if (!on_ground && !place_meeting(x, y + 1, obj_floor))
            {
                headBonk = false;
                vspd = 0;
            }
        }
        else if (!on_ground && !place_meeting(x, y - 1, obj_floor))
        {
            headBonk = false;
            vspd = 0;
        }
        
        x = _x;
    }
    
    if (holdRight)
    {
        if (hspd < 0)
            hspd = approach(hspd, 0, fric);
        
        if (state == STATE_JUMPF && jumpLeft)
            hspd = approach(hspd, max_hspd / 1.5, accel);
        else
            hspd = approach(hspd, max_hspd, accel);
        
        if (!fire1)
            faceLeft = false;
    }
    else if (holdLeft)
    {
        if (hspd > 0)
            hspd = approach(hspd, 0, fric);
        
        if (state == STATE_JUMPF && !jumpLeft)
            hspd = approach(hspd, -max_hspd / 1.5, accel);
        else
            hspd = approach(hspd, -max_hspd, accel);
        
        if (!fire1)
            faceLeft = true;
    }
    else
    {
        hspd = approach(hspd, 0, fric);
    }
    
    crouching = false;
    
    if (pressUp || pressDown)
        lookCount = 0;
    
    if (holdUp)
    {
        if (flip)
        {
            if (on_ground)
            {
                crouching = true;
                aimVert = 0;
                mask_index = s07_pMaskCrouchCeil;
                
                if (lookCount < 100 && firingDelay == 0)
                    lookCount = max(lookCount + 1, -10);
                else if (firingDelay == 1)
                    lookCount--;
            }
            else
            {
                aimVert = -1;
            }
        }
        else if (lookCount < 100)
        {
            lookCount = max(lookCount + 1, -10);
            aimVert = -1;
        }
    }
    else if (holdDown)
    {
        if (!flip)
        {
            if (on_ground)
            {
                crouching = true;
                aimVert = 0;
                mask_index = s07_pMaskCrouchGround;
                
                if (lookCount > -100 && firingDelay == 0)
                    lookCount = min(lookCount - 1, 10);
                else if (firingDelay == 1)
                    lookCount++;
            }
            else
            {
                aimVert = 1;
            }
        }
        else if (lookCount > -100)
        {
            lookCount = min(lookCount - 1, 10);
            aimVert = 1;
        }
    }
    else
    {
        if (firingDelay == 0 && abs(lookCount) <= 15)
            lookCount = clamp(approach(lookCount, 0, 0.5), -20, 20);
        
        if (!fire1)
            aimVert = 0;
    }
    
    if (crouching)
        hspd = 0;
    
    flipStart = false;
    
    if (on_ground)
    {
        longFallCount = 0;
        
        if (state == STATE_JUMP || state == STATE_JUMPF)
            state = 0;
        
        elecCount = 0;
        plat = -1;
        
        if ((fire2pressed && !place_meeting(x, y, o07_zDoor) && !place_meeting(x, y, o07__ExitArea)) && !(crouching && !flip && place_meeting(x, y - 24, obj_floor)) && !(crouching && flip && place_meeting(x, y + 24, obj_floor)))
        {
            if (holdLeft || holdRight)
            {
                hspd *= JUMPF_HBOOST;
                
                if (holdLeft)
                    jumpLeft = true;
                else
                    jumpLeft = false;
            }
            
            if (flip)
                vspd = S_JUMP_SPEED * -1;
            else
                vspd = S_JUMP_SPEED;
            
            state = STATE_JUMP;
        }
        
        varJumpCount = 0;
    }
    else
    {
        if (!holdUp && !holdDown)
            lookCount = 0;
        
        if (flip && vspd < 0)
            longFallCount = min(longFallCount + 1, longFallCountMax);
        else if (!flip && vspd > 0)
            longFallCount = min(longFallCount + 1, longFallCountMax);
        
        crouching = false;
        
        if (fire2pressed && !place_meeting(x, y, o07_NoFlipZone) && !place_meeting(x, y, o07_zDoor) && !place_meeting(x, y, o07__ExitArea))
        {
            trace(o07__Game.state);
            
            if (o07__Game.state != 1)
            {
                if (!place_meeting(x, y, obj_jumpthrubox))
                {
                    flip = !flip;
                }
                else
                {
                    if (flip)
                        flipqueue = 1;
                    else
                        flipqueue = -1;
                    
                    trace(flipqueue);
                }
                
                flipStart = true;
                
                if (flipped)
                    flipTime = 20;
            }
        }
        else if (fire2pressed)
        {
            with (o07__Game)
                scrSfx(soundPlayerFlipFail, 30, false, false);
        }
        
        if (!fire2)
        {
            if (varJumpCount < varJumpThresh)
            {
                varJumpCount += 1;
            }
            else if (flip)
            {
                if (vspd > 0)
                    vspd = 0;
            }
            else if (!flip)
            {
                if (vspd < 0)
                    vspd = 0;
            }
        }
        
        if (flip)
            vspd = approach(vspd, S_MAX_V * -1, S_GRAVITY);
        else
            vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    if (flipStart)
    {
        flipped = true;
        var _specialFlip = scr07_PlayerFlipMods(true);
        
        if (!_specialFlip)
        {
            with (o07__Game)
                scrSfx(soundPlayerFlip, 40, false, false);
        }
        
        if (verify(o07__Game))
        {
            if (modLoad[UnknownEnum.Value_0] >= o07__Game.modLimit)
            {
                o07__Game.hp = approach(o07__Game.hp, 1, 2);
                blink = 30;
                alarm[1] = 1;
                
                repeat (3)
                    scrCreateBullet(oFX_ExplosionSmall, x, y, scrRandom(360), -1, -1, 2);
            }
        }
    }
    else
    {
        scr07_PlayerFlipMods(false);
    }
}

enum UnknownEnum
{
    Value_0
}
