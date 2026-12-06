if (!verify(o11_Mas))
    exit;

button1p = false;
button2p = false;
scrGetInput(pnum);

if (global.g11_input[pnum] != 0)
{
    if (!button1 && (pressLeft || pressRight || pressUp || pressDown))
        button1p = true;
    
    if (holdLeft || holdRight || holdUp || holdDown)
        button1 = true;
    else
        button1 = false;
    
    if (!button2 && (fire1pressed || fire2pressed))
        button2p = true;
    
    if (fire1 || fire2)
        button2 = true;
    else
        button2 = false;
}
else
{
    if (!button1 && (fire1pressed || fire2pressed))
        button1p = true;
    
    if (fire1 || fire2)
        button1 = true;
    else
        button1 = false;
    
    if (!button2 && (pressLeft || pressRight || pressUp || pressDown))
        button2p = true;
    
    if (holdLeft || holdRight || holdUp || holdDown)
        button2 = true;
    else
        button2 = false;
}

if (state == 60)
{
    if (pnum == 0 && (image_index == 0 || image_index == 2))
        scrSfx(soundStep[scrChoose(0, 1, 2, 3)], 50);
    
    sprite_index = sRun[skin];
    
    if (xEntry++ >= 0)
    {
        scr11_activate(0);
        
        if (x > (camera_get_view_x(view_get_camera(0)) + 192))
            face = -1;
        
        state = 0;
    }
}
else if (state == 61)
{
    yy -= 128;
    y = yy;
    sprite_index = sJump[skin];
    image_speed = 0;
    yface = -1;
    yspeed = 5;
    state = 4;
}
else if (state == 70)
{
    if (tBeam == -144)
        scrSfx(sfx_engine_loop00, 5, true);
    
    if (tBeam++ >= 0)
    {
        mute(sfx_engine_loop00);
        state = 0;
    }
}

if (state == 0)
{
    if (instance_place(x, y + 1, oBlockPar) || collision_line(x - 4, y + 8, x + 3, y + 8, oCliff, 0, 0))
    {
        var move = false;
        
        if (button1 || button2)
            move = true;
        else
            dashState = 0;
        
        if (button1 && !button2)
            face = -1;
        else if (button2 && !button1)
            face = 1;
        
        event_user(1);
        
        if (state == 6)
            move = false;
        
        if (move)
        {
            if (dashState == 0)
            {
                mSpeed = face;
                xmomentum = 0;
            }
            else
            {
                mSpeed = face * 1.5;
                xmomentum = face;
            }
            
            scrMovX(mSpeed);
            
            if (sprite_index != sRun[skin] && state != 6)
            {
                sprite_index = sRun[skin];
                image_index = 0;
                
                if (dashState == 1)
                    image_speed = 0.25;
                else
                    image_speed = 0.125;
            }
        }
        else if (state != 6)
        {
            if (xmomentum != 0)
            {
                scrMovX(xmomentum);
                xmomentum = approach(xmomentum, 0, 0.1);
            }
            
            image_speed = 0;
            image_index = 0;
            
            if (xmomentum == 0)
                sprite_index = sIdle[skin];
            else
                sprite_index = sFric[skin];
        }
        
        if ((button1 && button2p) || (button2 && button1p))
        {
            sprite_index = sCharge[skin];
            image_speed = 0;
            mask_index = s11_PlayerMask;
            jcharge = 0;
            tDash = 0;
            dash = 0;
            state = 1;
            o11_Mas.metaCount = 0;
        }
        
        levelExit = instance_place(x, y, o11_LevelEnd);
        
        if (verify(levelExit))
        {
            if (levelExit.mode == 0)
            {
                with (o11_Mas)
                    event_user(0);
                
                face = 1;
                sprite_index = sRun[skin];
                image_speed = 0.125;
                
                if (move)
                    scrMovX(-face);
                
                state = 100;
                
                with (oPlayer)
                {
                    if (state != 100)
                        instance_destroy();
                }
            }
        }
    }
    else
    {
        sprite_index = sJump[skin];
        image_speed = 0;
        xspeed = face * 0.9;
        platPass = -1;
        y++;
        yy = y;
        state = 2;
    }
}
else if (state == 1)
{
    if (xmomentum != 0)
    {
        scrMovX(xmomentum);
        xmomentum = approach(xmomentum, 0, 0.1);
    }
    
    var jumpTrig = false;
    
    if (button1 && button2)
    {
        if (jcharge++ >= jchargemax)
            jumpTrig = true;
    }
    else
    {
        jumpTrig = true;
    }
    
    if (jumpTrig == true)
    {
        sprite_index = sJump[skin];
        image_index = 0;
        image_speed = 0;
        var jumpPow = 0;
        
        if (jcharge <= 3)
            jumpPow = 0;
        else if (jcharge < jchargemax)
            jumpPow = 1;
        else
            jumpPow = 2;
        
        scrSfx(soundJump[jumpPow], 20, false, false);
        yspeed = jumpYsp[jumpPow];
        xmomentum = 0;
        platPass = -1;
        xspeed = face * 0.9;
        state = 2;
    }
}
else if (state == 2)
{
    scrMovX(xspeed + flipSpd);
    
    if (flipState == 0 && !tackled && !stomped)
    {
        if (dash == 0)
        {
            if (button1p)
            {
                dash = -1;
                tDash = 15;
            }
            else if (button2p)
            {
                dash = 1;
                tDash = 15;
            }
        }
        else
        {
            if (tDash-- <= 0)
            {
                tDash = 0;
                dash = 0;
            }
            
            if ((dash == -1 && button2p) || (dash == 1 && button1p))
            {
                if (button1p)
                {
                    dash = -1;
                    tDash = 15;
                }
                else if (button2p)
                {
                    dash = 1;
                    tDash = 15;
                }
            }
            else if ((dash == -1 && button1p) || (dash == 1 && button2p))
            {
                flipSpd = dash * 1.5;
                tFlip = 0;
                
                if (dash == face)
                {
                    scrSfx(sfx_slash04, 25);
                    var d = scrFX(s11_FxDust, 0.25, x - (8 * face), y);
                    d.image_xscale = face;
                    dashState = 1;
                    slideBuffer = true;
                }
                else
                {
                    scrSfx(sfx_reverse00, 25);
                }
                
                tDash = 0;
                dash = 0;
                flipState++;
            }
        }
    }
    else if (flipState == 1)
    {
        if (abs(flipSpd) > 0.1)
        {
            flipSpd *= 0.9;
            
            if (abs(flipSpd) <= 0.1)
            {
                flipSpd = 0;
                flipState = 2;
            }
        }
    }
    
    if (tackled)
    {
        rot = -1 * face * 90;
    }
    else if (tFlip >= 0)
    {
        if (tFlip <= 9 && (tFlip % 3) == 0)
        {
            rot -= (90 * face);
            rot = scrWrap(rot, 360);
        }
        
        tFlip++;
        
        if (tFlip == 20)
            slideBuffer = false;
    }
    
    if (yspeed < yspeedmax)
        yspeed += grav;
    else
        yspeed = yspeedmax;
    
    var yTest = scrMovGrav(yspeed);
    
    if (yTest == 2)
    {
        xx = x;
        yplat = y;
        yspeed = 0;
        yface = 1;
        flipState = 0;
        tFlip = -1;
        flipSpd = 0;
        rot = 0;
        tackled = 0;
        stomped = 0;
        
        if (slideBuffer)
        {
            event_user(2);
        }
        else
        {
            if (button1 || button2)
            {
                sprite_index = sRun[skin];
                
                if (dashState == 1)
                    image_speed = 0.25;
                else
                    image_speed = 0.125;
            }
            else
            {
                sprite_index = sIdle[skin];
            }
            
            state = 0;
        }
    }
    else
    {
        var stompTrig = false;
        
        if (button1 && button2p)
        {
            face = -1;
            stompTrig = true;
        }
        else if (button2 && button1p)
        {
            face = 1;
            stompTrig = true;
        }
        
        if (stompTrig)
        {
            scrSfx(sfx_metal01, 30, false, false);
            slideBuffer = false;
            flipState = 0;
            tFlip = -1;
            flipSpd = 0;
            rot = 0;
            xx = x;
            yy = y;
            yface = -1;
            yspeed = 0;
            xmomentum = 0;
            dash = 0;
            tDash = 0;
            dashState = 0;
            state = 3;
        }
    }
    
    var lExit = instance_place(x, y, o11_LevelEnd);
    
    if (lExit)
    {
        if (lExit.mode == 1)
        {
            with (o11_Mas)
                event_user(0);
            
            yspeed = 5;
            state = 101;
            
            with (oPlayer)
            {
                if (state != 101)
                    instance_destroy();
            }
        }
    }
}
else if (state == 3)
{
    if (button1 && !button2)
        face = -1;
    else if (button2 && !button1)
        face = 1;
    
    if (stime++ == 10)
    {
        stime = 0;
        xspeed = 0;
        yspeed = 5;
        stompTrail = 0;
        state = 4;
    }
}
else if (state == 4)
{
    if (button1 && !button2)
        face = -1;
    else if (button2 && !button1)
        face = 1;
    
    if (stompTrail < 8)
        stompTrail++;
    
    var bHit = false;
    var enemy = collision_rectangle(x - 8, yy + 8, x + 8, yy + 8 + yspeed, oEnemy, 0, 0);
    var boingo = collision_rectangle(x - 8, yy + 8, x + 8, yy + 8 + yspeed, o11__BouncePar, 0, 0);
    var oplayer = collision_rectangle(x - 8, yy + 8, x + 8, yy + 8 + yspeed, oPlayer, 0, 0);
    var cliff = instance_place(x, yy + yspeed, oCliff);
    var block = instance_place(x, yy + yspeed, oBlockPar);
    
    if (verify(boingo))
    {
        mute(sfx_die02);
        scrSfx(sfx_bounce01, 50);
        scrFFrame(8);
        y = boingo.y - 8;
        yy = y;
        yspeed = boingo.boingoyboost;
        platPass = -1;
        
        with (boingo)
        {
            bnce = 1;
            t = 0;
            step = 0;
            
            if (hidden)
                visible = true;
            
            image_index = 1;
        }
        
        if (!button1 && !button2)
            xspeed = 0;
        else
            xspeed = face * 0.9;
        
        bHit = true;
        state = 2;
    }
    else if (verify(enemy))
    {
        if (enemy.invincible != 3)
        {
            bHit = true;
            state = 2;
            y = (enemy.y - 8) + enemy.ybOff;
            yy = y;
            
            while (place_meeting(x, y, oBlockPar))
                y++;
            
            yspeed = stompbounce;
            platPass = -1;
            
            if (enemy.invincible == 0 || enemy.invincible == 2)
            {
                mute(sfx_bounce02);
                scrSfx(sfx_die02, 50);
            }
            
            if (enemy.invincible == 0)
            {
                if (enemy.explosion == 0)
                {
                    with (enemy)
                        scrFX(s11_FxExpl, 0.5, x + xDieOffset, y + yDieOffset);
                }
                else
                {
                    with (enemy)
                    {
                        scrFX(s11_FxExpl, 0.5, (x + xDieOffset) - 8, y + yDieOffset);
                        scrFX(s11_FxExpl, 0.5, x + xDieOffset + 8, y + yDieOffset);
                        scrFX(s11_FxExpl, 0.5, (x + xDieOffset) - 8, y + yDieOffset + 16);
                        scrFX(s11_FxExpl, 0.5, x + xDieOffset + 8, y + yDieOffset + 16);
                    }
                }
                
                with (enemy)
                    instance_destroy();
                
                scrFFrame(8);
            }
            else if (enemy.invincible == 1)
            {
                scrSfx(sfx_damage00, 75);
                yspeed = -2;
                
                with (o11_Mas)
                {
                    playersAlive--;
                    
                    if (playersAlive == 0)
                        camMode = 0;
                }
                
                state = 9;
            }
            else if (enemy.invincible == 2)
            {
                enemy.dHit = 1;
                scrFFrame(8);
            }
            
            if (!button1 && !button2)
                xspeed = 0;
            else
                xspeed = face * 0.9;
        }
    }
    
    if (verify(oplayer))
    {
        if (oplayer.state == 0)
        {
            mute(sfx_die02);
            scrSfx(sfx_bounce01, 50);
            scrFFrame(8);
            y = oplayer.y - 16;
            yy = y;
            yspeed = -2.8;
            platPass = -1;
            
            with (oplayer)
            {
                tStun = 0;
                dash = 0;
                tDash = 0;
                sprite_index = sStun[skin];
                image_index = 0;
                image_speed = 0;
                state = 7;
            }
            
            if (!button1 && !button2)
                xspeed = 0;
            else
                xspeed = face * 0.9;
            
            bHit = true;
            state = 2;
            
            if (++o11_Mas.metaCount == 3)
            {
                scrSfx(sfx_score02, 65);
                global.g11_metaTrigger = true;
            }
        }
    }
    
    if (verify(cliff))
    {
        if (cliff.object_index == o11_mPlat)
            block = cliff;
        else if (platPass == -1)
            platPass = cliff.y;
        else if (platPass != cliff.y)
            block = cliff;
    }
    
    if (verify(block) && !bHit)
    {
        scrSfx(sfx_thud02, 70);
        event_user(0);
        
        with (oEnemy)
        {
            if (scrOnScreenEx(0))
                passiveStomp = true;
        }
        
        y = block.y - 8;
        yy = y;
        yplat = y;
        yspeed = 0;
        o11_Mas.shake = true;
        scrFX(s11_FxDust, 0.25, x - 14, y + 4);
        var d = scrFX(s11_FxDust, 0.25, x + 14, y + 4);
        d.image_xscale = -1;
        bHit = true;
        state = 5;
    }
    
    if (!bHit)
    {
        yy += yspeed;
        y = floor(yy);
    }
    
    var lExit = instance_place(x, y, o11_LevelEnd);
    
    if (lExit)
    {
        if (lExit.mode == 1)
        {
            with (o11_Mas)
                event_user(0);
            
            state = 101;
            
            with (oPlayer)
            {
                if (state != 101)
                    instance_destroy();
            }
        }
    }
}
else if (state == 5)
{
    if (button1 && !button2)
        face = -1;
    else if (button2 && !button1)
        face = 1;
    
    event_user(1);
    
    if (stime++ >= 20)
    {
        stime = 0;
        yface = 1;
        
        if (slideBuffer)
        {
            event_user(2);
        }
        else
        {
            if (button1 || button2)
            {
                sprite_index = sRun[skin];
                image_speed = 0.125;
            }
            else
            {
                sprite_index = sIdle[skin];
            }
            
            state = 0;
        }
    }
}
else if (state == 6)
{
    scrMovX(2 * face);
    
    if (button1 && button2)
        jumpBuffer = true;
    
    var oplayer = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, oPlayer, 0, 1);
    
    if (oplayer && TACKLE_ON)
    {
        if (oplayer.state == 0)
        {
            scrFFrame(8);
            mute(sfx_slash07);
            scrSfx(sfx_damage00, 50);
            
            with (oplayer)
            {
                if (other.x < x)
                    xspeed = TACKLE_XPEED;
                else
                    xspeed = -TACKLE_XPEED;
                
                yspeed = -TACKLE_YSPEED;
                sprite_index = sJump[skin];
                image_index = 0;
                image_speed = 0;
                tackled = 1;
                state = 2;
            }
        }
    }
    
    if (tSlide < 8)
    {
        tSlide++;
    }
    else if (!place_meeting(x, y - 4, oBlockPar))
    {
        tSlide = 0;
        mask_index = s11_PlayerMask;
        
        if (jumpBuffer)
        {
            scrSfx(sfx_text00, 10);
            sprite_index = sCharge[skin];
            image_speed = 0;
            jcharge = 0;
            tDash = 0;
            dash = 0;
            state = 1;
        }
        else if (instance_place(x, y + 1, oBlockPar) || instance_place(x, y + 1, oCliff))
        {
            mSpeed = 2 * face;
            state = 0;
        }
        else
        {
            sprite_index = sJump[skin];
            xspeed = face * 0.9;
            state = 2;
        }
    }
}
else if (state == 7)
{
    tStun++;
    
    if (tStun > 8)
    {
        if ((tStun % 2) == 0)
        {
            if (sprite_index == sStun[skin])
                sprite_index = sIdle[skin];
            else
                sprite_index = sStun[skin];
        }
    }
    
    if (tStun >= STUN_TIME)
    {
        tStun = 0;
        
        if (button1 || button2)
        {
            sprite_index = sRun[skin];
            image_speed = 0.125;
        }
        else
        {
            sprite_index = sIdle[skin];
        }
        
        state = 0;
    }
}
else if (state == 50)
{
    if (waterExit)
    {
        button1p = false;
        button2p = false;
        
        if (tWaterExit++ >= 20)
        {
            tWaterExit = 0;
            
            if (scrIRandomRange(0, 1) == 0)
                button1p = true;
            else
                button2p = true;
        }
        
        if (y < (camera_get_view_y(view_get_camera(0)) - 40))
        {
            o11_Mas.state = 10;
            global.g11_level++;
            global.g11_transition = 0;
            state = 110;
        }
    }
    
    if (iSwim > 0)
    {
        iSwim--;
        
        if (iSwim == 35)
            image_index = 1;
        else if (iSwim == 0)
            image_index = 0;
    }
    
    if (tBubble++ >= 300)
    {
        tBubble = scrChoose(0, 60, 270);
        var bub = instance_create(x + scrIRandomRange(-2, 2), y - 8, o11_Bubble);
        bub.image_index = skin;
    }
    
    xspeed *= 0.99;
    
    if (abs(xspeed) < 0.1)
        xspeed = 0;
    
    yspeed += 0.015;
    
    if (place_meeting(x, y + ceil(yspeed), oBlockPar))
        yspeed = 0;
    
    if (button1p || button2p)
        scrSfx(soundSwim[scrChoose(0, 1, 2)], 20);
    
    if (button1p)
    {
        face = -1;
        xspeed -= 0.6;
        yspeed -= 0.4;
        image_index = 0;
        iSwim = 40;
    }
    else if (button2p)
    {
        face = 1;
        xspeed += 0.6;
        yspeed -= 0.4;
        image_index = 0;
        iSwim = 40;
    }
    
    xspeed = clamp(xspeed, -1, 1);
    yspeed = clamp(yspeed, -1, 0.5);
    scrMovX(xspeed);
    scrMovY(yspeed);
    
    if (!waterExit)
    {
        if (y < (camera_get_view_y(view_get_camera(0)) + 8))
        {
            y = camera_get_view_y(view_get_camera(0)) + 8;
            yy = y;
        }
        
        var lExit = instance_place(x, y, o11_LevelEnd);
        
        if (lExit)
        {
            with (o11_Mas)
                event_user(0);
            
            o11_Mas.camMode = 0;
            tWaterExit = 0;
            waterExit = true;
            
            with (oPlayer)
            {
                if (!waterExit)
                    instance_destroy();
            }
        }
    }
}

var flipper = instance_place(x, y, o11_eFlipped);

if (flipper)
{
    if (flipper.state != 5)
    {
        mute(sfx_thud02);
        scrSfx(sfx_bubble00b, 50);
        
        if (x < flipper.x)
            flipper.xsp = 1.5;
        else
            flipper.xsp = -1.5;
        
        flipper.ysp = -1.5;
        flipper.t = 0;
        flipper.image_index = 0;
        flipper.image_speed = 0;
        flipper.state = 5;
    }
}

if (state != 9 && state != 10 && state < 100)
{
    var enemy = instance_place(x, y, oEnemy);
    
    if (enemy)
    {
        if (enemy.dangerous)
        {
            yspeed = -2;
            
            with (o11_Mas)
            {
                playersAlive--;
                
                if (playersAlive == 0)
                    camMode = 0;
            }
            
            state = 9;
        }
    }
    else if (place_meeting(x, y, oHarm))
    {
        yspeed = -2;
        
        with (o11_Mas)
        {
            playersAlive--;
            
            if (playersAlive == 0)
                camMode = 0;
        }
        
        state = 9;
    }
    
    if (place_meeting(x, y, oBlockPar))
    {
        with (o11_Mas)
        {
            playersAlive--;
            
            if (playersAlive == 0)
                camMode = 0;
        }
        
        tDeath = 999;
        state = 9;
    }
    
    if (state == 9)
        scrSfx(sfx_damage00, 75);
}

if (!splash)
{
    if (instance_place(x, y, o11_Water))
    {
        scrSfx(sfx_splash00, 80);
        scrFX(s11_Splash, 0.25, floor(x / 16) * 16, floor(y / 16) * 16);
        
        with (o11_Mas)
        {
            if (playersAlive == 1)
                camMode = 0;
        }
        
        visible = false;
        splash = true;
    }
}

if (state != 100)
{
    if (x < (camera_get_view_x(view_get_camera(0)) + 8))
    {
        x = camera_get_view_x(view_get_camera(0)) + 8;
        xx = x;
    }
    else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
    {
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
        xx = x;
    }
}

if (state < 10 || state == 50)
{
    var _pitDeath = false;
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 216))
    {
        tPitDeath = 0;
    }
    else
    {
        var _camVert = false;
        
        with (o11_Mas)
        {
            if (camMode == CAMERA_MODE_VERT_FREE || camMode == CAMERA_MODE_VERT_UP)
                _camVert = true;
        }
        
        if (!_camVert || instance_number(oPlayer) == 1)
            _pitDeath = true;
        else if (tPitDeath++ >= 30)
            _pitDeath = true;
    }
    
    if (_pitDeath)
    {
        xspeed = 0;
        yspeed = 0;
        
        if (!splash)
        {
            scrSfx(sfx_explosion02, 76);
            var fx = instance_create(x, y, o11_FxBoom);
            fx.depth = depth;
        }
        
        with (o11_Mas)
            playersAlive--;
        
        if (instance_number(oPlayer) == 1)
        {
            state = 10;
        }
        else
        {
            with (o11_Mas)
            {
                xCamLerp = camera_get_view_x(view_get_camera(0));
                yCamLerp = camera_get_view_y(view_get_camera(0));
                tCamLerp = tCamLerpMax;
            }
            
            instance_destroy();
        }
    }
}

if (state == 9)
{
    tDeath++;
    
    if ((tDeath % 5) == 0)
    {
        rot += (90 * face);
        rot = scrWrap(rot, 360);
    }
    
    xx -= face;
    x = round(xx);
    yspeed += 0.08;
    yy += yspeed;
    y = round(yy);
    
    if (tDeath >= 40)
    {
        scrSfx(sfx_explosion02, 76);
        var fx = instance_create(x, y, o11_FxBoom);
        fx.depth = depth;
        
        if (instance_number(oPlayer) == 1)
        {
            tDeath = 0;
            state = 10;
        }
        else
        {
            with (o11_Mas)
            {
                xCamLerp = camera_get_view_x(view_get_camera(0));
                yCamLerp = camera_get_view_y(view_get_camera(0));
                tCamLerp = tCamLerpMax;
            }
            
            instance_destroy();
        }
    }
}

if (state == 10)
{
    if (tDeath++ >= 90)
    {
        global.g11_transition = 1;
        
        with (o11_Mas)
        {
            tCamLerp = -1;
            state = 11;
        }
    }
}

if (state == 100)
{
    if (pnum == 0 && (image_index == 0 || image_index == 2))
        scrSfx(soundStep[scrChoose(0, 1, 2, 3)], 50);
    
    xx += face;
    x = floor(xx);
    
    if (visible)
    {
        if (x >= (levelExit.x + 32))
        {
            visible = false;
            scr11_activate(1);
        }
    }
    
    if (x >= (levelExit.x + 64))
    {
        with (o11_Mas)
        {
            tCamLerp = -1;
            state = 10;
        }
        
        if (global.g11_level == 21)
            global.g11_level = 4;
        
        global.g11_level++;
        global.g11_transition = 0;
        
        with (oPlayer)
            instance_destroy();
    }
}
else if (state == 101)
{
    if (visible)
    {
        if (y >= (camera_get_view_y(view_get_camera(0)) + 216))
        {
            xspeed = 0;
            visible = false;
            scr11_activate(1);
        }
    }
    
    scrMovX(xspeed);
    scrMovY(yspeed);
    
    if (y >= (camera_get_view_y(view_get_camera(0)) + 224 + 224))
    {
        with (o11_Mas)
        {
            tCamLerp = -1;
            state = 10;
        }
        
        global.g11_level++;
        global.g11_transition = 0;
        
        with (oPlayer)
            instance_destroy();
    }
}
