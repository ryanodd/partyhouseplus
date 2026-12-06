if (playerControl && state < 8)
    scrGetInput(0);

if (tChargeFx > 0)
    tChargeFx--;

if (iframes > 0)
    iframes--;

die = false;

if (!invincible && iframes == 0 && state < 5)
{
    var _bul = instance_place(x, y, oHarm);
    var _enemy = instance_place(x, y, oEnemy);
    
    if (verify(_bul))
    {
        if (_bul.dest)
        {
            with (_bul)
                instance_destroy();
        }
        
        die = true;
    }
    
    if (verify(_enemy))
    {
        if (_enemy.dangerous)
            die = true;
    }
    
    if (die)
    {
        if (familiar == -4)
        {
            with (o24_Mas)
                scrSfx(soundPlayerDie, 80);
        }
        else
        {
            with (o24_Mas)
                scrSfx(soundPlayerDontDie, 80);
        }
        
        scrFFrame(4);
        mask_index = s24_PlayerMask;
        hover = 0;
        ySpeed = -2.5;
        xSpeed = -face;
        stateAtt = 0;
        tAtt = -1;
        tFireCharge = 0;
        state = 8;
    }
}

if (state == 0 && tAtt == -1)
{
    xLeft = (x - sprite_get_xoffset(mask_index)) + sprite_get_bbox_left(mask_index);
    xRight = (x - sprite_get_xoffset(mask_index)) + sprite_get_bbox_right(mask_index);
    
    if (!instance_place(x, y + 1, obj_floor) && !collision_line(xLeft, y + 32, xRight, y + 32, oCliff, 1, 0))
        hover++;
    else
        hover = 0;
    
    if (hover < 4)
    {
        if (holdLeft)
        {
            face = -1;
            iBottom += 0.15;
        }
        else if (holdRight)
        {
            face = 1;
            iBottom += 0.15;
        }
        else
        {
            iBottom = 0;
        }
        
        if (iTop >= 3)
            iBottom -= 3;
        
        if (holdUp)
        {
            iTop = 1;
            aim = -45;
        }
        else
        {
            iTop = 0;
            aim = 0;
        }
        
        if (tAtt == -1 && fire1pressed)
        {
            tAtt = 2;
            sTop = s24_PlayerTopWindup;
        }
        else if (fire2pressed)
        {
            hover = 0;
            
            if (holdLeft || holdRight)
                xSpeed = face;
            else
                xSpeed = 0;
            
            sBottom = s24_PlayerBottomJump;
            iBottom = 0;
            ySpeed = jumpSpeed;
            state = 2;
        }
        else if (holdDown)
        {
            if (hover == 0)
            {
                mask_index = s24_PlayerCrouchMask;
                sBottom = s24_PlayerBottomCrouch;
                iBottom = 0;
                
                if (sTop != s24_PlayerTopFire && sTop != s24_PlayerTopWindup)
                    sTop = s24_PlayerTopCrouch;
                
                state = 3;
            }
        }
        else
        {
            if (holdLeft || holdRight)
            {
                xSpeed = face * runSpeed;
                sBottom = s24_PlayerBottomWalk;
            }
            else
            {
                xSpeed = 0;
                sBottom = s24_PlayerBottomIdle;
            }
            
            scrMovX(xSpeed);
        }
    }
    else
    {
        hover = 0;
        
        if (holdLeft || holdRight)
            xSpeed = face;
        else
            xSpeed = 0;
        
        ySpeed = 0;
        sBottom = s24_PlayerBottomJump;
        iBottom = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (holdLeft)
        face = -1;
    else if (holdRight)
        face = 1;
    
    if (holdUp)
    {
        iTop = 1;
        aim = -45;
    }
    else if (holdDown)
    {
        iTop = 2;
        aim = 45;
    }
    else
    {
        iTop = 0;
        aim = 0;
    }
    
    if (tAtt == -1 && fire1pressed)
    {
        tAtt = 2;
        sTop = s24_PlayerTopWindup;
    }
    
    scrMovX(xSpeed);
    var _jumpState = scrMovGrav(ySpeed);
    ySpeed += grav;
    
    if (_jumpState == 1)
    {
        y = ceil(yy);
        var _safety = 0;
        
        while (!instance_place(x, y - 1, obj_floor))
        {
            y--;
            
            if (_safety++ >= 100)
                break;
        }
        
        yy = y;
        ySpeed = 0;
    }
    else if (_jumpState == 2)
    {
        yPlat = y;
        ySpeed = 0;
        aim = 0;
        mask_index = s24_PlayerCrouchMask;
        sBottom = s24_PlayerBottomCrouch;
        iBottom = 0;
        
        if (sTop != s24_PlayerTopWindup && sTop != s24_PlayerTopFire)
            sTop = s24_PlayerTopCrouch;
        
        iTop = 0;
        jumpDly = 12;
        state = 3;
    }
}
else if (state == 3)
{
    if (tAtt == -1 && fire1pressed)
    {
        tAtt = 2;
        sTop = s24_PlayerTopWindup;
    }
    
    if (jumpDly > 0)
    {
        jumpDly--;
    }
    else if (tAtt == -1)
    {
        if (holdLeft)
            face = -1;
        else if (holdRight)
            face = 1;
        
        if (!place_meeting(x, y + 1, oBlockPar) && !place_meeting(x, y + 1, oCliff))
        {
            hover = 0;
            xSpeed = 0;
            ySpeed = 0;
            
            if (sTop != s24_PlayerTopWindup)
                sTop = s24_PlayerTopIdle;
            
            sBottom = s24_PlayerBottomJump;
            iBottom = 0;
            state = 2;
        }
        else if (!holdDown)
        {
            mask_index = s24_PlayerMask;
            
            if (sTop != s24_PlayerTopWindup)
                sTop = s24_PlayerTopIdle;
            
            sBottom = s24_PlayerBottomIdle;
            state = 0;
        }
        else if (fire2pressed)
        {
            mask_index = s24_PlayerMask;
            sBottom = s24_PlayerBottomJump;
            iBottom = 0;
            
            if (sTop != s24_PlayerTopWindup)
                sTop = s24_PlayerTopIdle;
            
            if (collision_line(x - 9, y + 32, x + 8, y + 32, oCliff, 1, 0) && !place_meeting(x, y + 1, oBlockPar))
            {
                xSpeed = 0;
                ySpeed = 0;
                var mplat = instance_place(x, y + 1, o24_mplat);
                
                if (verify(mplat))
                {
                    if (mplat.dir == 270)
                    {
                        yy += 4;
                        y += 4;
                    }
                }
                
                yy += 2;
                y += 2;
                state = 2;
            }
            else
            {
                hover = 0;
                
                if (holdLeft || holdRight)
                    xSpeed = face;
                else
                    xSpeed = 0;
                
                sBottom = s24_PlayerBottomJump;
                iBottom = 0;
                ySpeed = jumpSpeed;
                state = 2;
            }
        }
    }
}
else if (state == 8)
{
    scrMovX(xSpeed);
    var _jumpState = scrMovGrav(ySpeed);
    ySpeed += (grav * 0.5);
    aim = 0;
    
    if (_jumpState == 1)
    {
        y = ceil(yy);
        var _safety = 0;
        
        while (!instance_place(x, y - 1, obj_floor))
        {
            y--;
            
            if (_safety++ >= 100)
                break;
        }
        
        yy = y;
        ySpeed = 0;
    }
    else if (_jumpState == 2)
    {
        if (verify(familiar))
        {
            with (familiar)
            {
                t = 0;
                sprite_index = s24_FamiliarYield;
                image_index = 0;
                image_speed = 0.16666666666666666;
                state = 9;
            }
            
            familiar = -4;
            mask_index = s24_PlayerCrouchMask;
            sTop = s24_PlayerTopCrouch;
            iTop = 0;
            sBottom = s24_PlayerBottomCrouch;
            iBottom = 0;
            deathBounce = 0;
            jumpDly = 30;
            iframes = 210;
            state = 3;
        }
        else
        {
            with (o24_Mas)
                scrSfx(soundPlayerBounce, 80);
            
            deathBounce++;
            
            if (deathBounce < 2)
            {
                ySpeed = -1.5;
            }
            else
            {
                t = 0;
                state = 9;
            }
        }
    }
}
else if (state == 9)
{
    if (t++ >= 60)
    {
        var _delayRebirthStart = false;
        
        with (o24_SpecialRoom)
        {
            if (state == 1 || state == 2)
                _delayRebirthStart = true;
        }
        
        if (!_delayRebirthStart)
        {
            if (!introDeath && global.cheatID == 0)
                global.g24_deaths++;
            
            introDeath = false;
            
            with (o24_Mas)
                event_user(3);
            
            deathBounce = 3;
            depth = 40;
            t = 0;
            state = 10;
        }
    }
}
else if (state == 10)
{
    if (soulFragmentCount == 0)
    {
        with (o24_Mas)
            event_user(4);
        
        global.g24_time = max(global.g24_time, 20);
        mask_index = s24_PlayerCrouchMask;
        sTop = s24_PlayerTopCrouch;
        iTop = 0;
        sBottom = s24_PlayerBottomCrouch;
        iBottom = 0;
        weaponCurr = 3;
        jumpDly = 30;
        deathBounce = 0;
        depth = 0;
        iframes = 300;
        state = 3;
        
        if (verify(o24_Mas) && global.g24_deaths == o24_Mas.GARDEN_GOAL)
            scrWin(global.GARDEN_WIN);
    }
}

if (state < 5)
{
    if (fire1)
    {
        if (tFireCharge < 24)
        {
            tFireCharge++;
            
            if (tFireCharge == 24)
            {
                sTop = s24_PlayerTopWindup;
                tChargeFx = 5;
            }
        }
    }
    else if (tFireCharge != 0)
    {
        if (tFireCharge == 24)
        {
            chargeShot = true;
            event_user(0);
            stateAtt = 1;
        }
        
        tFireCharge = 0;
    }
    
    if (tAtt != -1)
    {
        if (tAtt-- <= 0)
        {
            if (stateAtt == 0)
            {
                chargeShot = false;
                event_user(0);
                stateAtt++;
            }
            else
            {
                if (state == 3)
                    sTop = s24_PlayerTopCrouch;
                else
                    sTop = s24_PlayerTopIdle;
                
                tAtt = -1;
                stateAtt = 0;
            }
        }
    }
    
    event_user(1);
}

var secret = instance_place(x, y, o24_SecretTrigger);

if (verify(secret))
{
    if (secret.state == 0)
    {
        with (o24_Mas)
            scrSfx(soundSecretTrigger, 70);
        
        secret.state = 1;
    }
}

var _cameraSet = instance_place(x, y, o24_CamSet);

with (_cameraSet)
{
    if (state == 0 && instance_exists(o24_Mas))
    {
        var _xview = camera_get_view_x(view_get_camera(0));
        var _yview = camera_get_view_y(view_get_camera(0));
        
        if (xCamMin != -1)
            o24_Mas.xCamMin = xCamMin;
        
        if (xCamMax != -1)
            o24_Mas.xCamMax = xCamMax;
        
        if (yCamMin != -1)
            o24_Mas.yCamMin = yCamMin;
        
        if (yCamMax != -1)
            o24_Mas.yCamMax = yCamMax;
        
        if (camMode != -1)
            o24_Mas.camMode = camMode;
        
        if (camModeDest != -1)
            o24_Mas.camModeDest = camModeDest;
        
        o24_Mas.tCamSnap = 0;
        o24_Mas.xCamPrev = _xview;
        o24_Mas.yCamPrev = _yview;
        
        if (bossType)
        {
            with (o24_Mas)
            {
                currZone = UnknownEnum.Value_8;
                scrBGM(zoneBgm[currZone]);
            }
            
            bossType = false;
        }
        
        state = 1;
    }
}

if (screenLock)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    
    if (x < (_xview + 8))
    {
        x = _xview + 8;
        xx = x;
    }
    else if (x > ((_xview + 384) - 8))
    {
        x = (_xview + 384) - 8;
        xx = x;
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
