if (state == 0)
{
    tAnim = ++tAnim % 25;
    
    if (tAnim == 0)
        image_index = ++image_index % 2;
    
    if (camera_get_view_y(view_get_camera(0)) == 448)
    {
        t = ++t % 30;
        
        if (t == 0)
        {
            ysp = 0.1;
            image_index = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    t++;
    
    if ((t % 8) == 0)
    {
        if (t == 64)
        {
            muteBGM();
            
            with (o31_Mas)
                scrSfx(soundZalfadorTransform, 70);
        }
        
        if (t < 64)
        {
            if (image_index == 0)
                image_index = 12;
            else
                image_index = 0;
        }
        else if (t < 136)
        {
            if (image_index == 12)
                image_index = 13;
            else
                image_index = 12;
        }
    }
    
    if (t > 90)
    {
        ysp *= 1.05;
        ysp = min(ysp, 16);
        yy += ysp;
        y = floor(yy);
        
        if (y > (camera_get_view_y(view_get_camera(0)) + 216))
        {
            t = 0;
            sprite_index = s31_eZalfadorHead;
            state = 2;
        }
    }
}
else if (state == 2)
{
    t = ++t % 30;
    
    if (t == 0)
    {
        scrBGM(bgm31_stingBoss, false);
        
        with (o31_Mas)
            screenshake = true;
        
        for (var i = 0; i < 2; i++)
        {
            eye[i] = instance_create((xHead - 32) + (64 * i), yHead + 8, o31_eZalfadorEye);
            eye[i].dad = id;
            
            if (i == 0)
                eye[i].face = -1;
        }
        
        for (var i = 0; i < 6; i++)
        {
            stateArm[i] = 0;
            tArm[i] = 60;
            posArm[i] = 3;
            posArmPrev[i] = posArm[i];
            
            for (var j = 0; j < (orbArmNum + 1); j++)
                xArmsOff[(i * 10) + j] = 0;
            
            var _x, _y;
            
            if (i < 3)
            {
                _x = xBody - (xArmPos[i][3] * 16);
                _y = (yBody - 40) + (yArmPos[i][3] * 16);
            }
            else
            {
                _x = xBody + (xArmPos[i - 3][3] * 16);
                _y = (yBody - 40) + (yArmPos[i - 3][3] * 16);
            }
            
            arm[i] = instance_create(_x, _y, o31_eZalfadorArm);
        }
        
        state = 10;
    }
}
else if (state == 10)
{
    if (yBodyRise > 1)
    {
        yBodyRise -= clamp(yBodyRise * 0.02, 0.1, 0.3);
    }
    else
    {
        yBodyRise = 0;
        t = ++t % 30;
        
        if (t == 0)
        {
            scrBGM(bgm31_bossFinal);
            
            with (o31_Mas)
                screenshake = false;
            
            with (o31_eZalfadorEye)
                invincible = 0;
            
            with (o31_eZalfadorArm)
            {
                state = 0;
                invincible = 0;
                image_index = scrChoose(IMAGE_LOOK_225, IMAGE_LOOK_270, IMAGE_LOOK_315);
            }
            
            state = 20;
        }
    }
}

if (state < 10)
    exit;

if (state < 65)
{
    xSineBody = scrWrap(xSineBody + 0.4, 360);
    xBodyOff += (dsin(xSineBody) * 0.03);
    xBody = round(camera_get_view_x(view_get_camera(0)) + 192 + xBodyOff);
    ySineBody = scrWrap(ySineBody + 2.2, 360);
    yBodyOff += (dsin(ySineBody) * 0.12);
    yBody = round(camera_get_view_y(view_get_camera(0)) + 108 + yBodyOff + yBodyRise);
    ySineHead = scrWrap(ySineHead + 5, 360);
    yHeadOff += (dsin(ySineHead) * 0.1);
    xHead = xBody;
    yHead = round(((yBody - 36) + yHeadOff) - (2 * image_index));
    x = xHead;
    y = yHead;
    var _gameOver = false;
    
    with (o31_Mas)
    {
        if (state == STATE_GAME_OVER)
            _gameOver = true;
    }
    
    if (!dead)
    {
        var edead = 0;
        
        for (var i = 0; i < 2; i++)
        {
            if (instance_exists(eye[i]))
            {
                eye[i].x = round((xHead - 32) + (64 * i));
                eye[i].y = round(yHead + 8);
            }
            else
            {
                edead++;
            }
        }
        
        if (edead == 2 && !_gameOver)
            dead = true;
    }
    
    xSineArms = scrWrap(xSineArms + 5, 360);
    var _sin = scrWrap(ySineBody - 45, 360);
    yArmsOff += (dsin(_sin) * 0.12);
    
    for (var i = 0; i < 6; i++)
    {
        var ii = i % 3;
        var xa, ya;
        
        if (stateArm[i] == 0)
        {
            xa = xArmPos[ii][posArm[i]];
            ya = yArmPos[ii][posArm[i]];
            tArm[i]--;
            
            if (tArm[i] <= 0)
            {
                tArm[i] = 0;
                
                while (posArm[i] == posArmPrev[i])
                    posArm[i] = scrIRandomRange(0, 5);
                
                stateArm[i] = 1;
            }
        }
        else if (stateArm[i] == 1)
        {
            xa = xArmPos[ii][posArmPrev[i]];
            ya = yArmPos[ii][posArmPrev[i]];
            var xb = xArmPos[ii][posArm[i]];
            var yb = yArmPos[ii][posArm[i]];
            tArm[i]++;
            xa = scr31_Ease(tArm[i], xa, xb - xa, 60);
            ya = scr31_Ease(tArm[i], ya, yb - ya, 60);
            
            if (tArm[i] >= 60)
            {
                tArm[i] = scrIRandomRange(1, 7) * 20;
                posArmPrev[i] = posArm[i];
                stateArm[i] = 0;
            }
        }
        
        if (instance_exists(arm[i]))
        {
            for (var j = 0; j < 6; j++)
            {
                _sin = scrWrap(xSineArms + (90 * i) + (45 * (j % 10)), 360);
                xArmsOff[(i * 10) + j] += dsin(_sin) * max(0, 0.5 - (j * 0.1));
            }
            
            if (i < 3)
                arm[i].x = (xBody - (xa * 16)) + xArmsOff[i * 10];
            else
                arm[i].x = xBody + (xa * 16) + xArmsOff[i * 10];
            
            arm[i].y = round(((camera_get_view_y(view_get_camera(0)) + 108) - 40) + yArmsOff) + (ya * 16) + yBodyRise;
        }
    }
}

if (state == 20)
{
    t = ++t % 480;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundZalfadorMouthOpen, 50, false, false);
        
        image_index = 1;
        state++;
    }
}
else if (state == 21)
{
    t = ++t % 15;
    
    if (t == 0)
    {
        if (image_index < 2)
        {
            image_index++;
        }
        else
        {
            tongue = instance_create(xHead, yHead + 48, o31_eZalfadorTongue);
            tongue.dad = id;
            state++;
        }
    }
}
else if (state == 22)
{
    t++;
    
    if (instance_exists(tongue))
    {
        tongue.xr = xHead;
        tongue.yr = yHead + 48;
    }
    
    if (t >= 300)
    {
        t = 0;
        
        with (tongue)
            state = 1;
        
        state++;
    }
}
else if (state == 23)
{
}
else if (state == 24)
{
    t = ++t % 15;
    
    if (t == 0)
    {
        if (image_index > 0)
        {
            image_index--;
        }
        else
        {
            t = scrChoose(0, 0, 60);
            state = 20;
        }
    }
}

if (state < 50)
{
    if (dead)
    {
        muteBGM();
        
        with (o31_Mas)
        {
            scrSfx(soundBossDie, 70);
            screenshake = true;
        }
        
        with (o31__ePar)
        {
            if (passivelyDeletable)
                instance_destroy();
        }
        
        with (o31__eBulletPar)
        {
            if (passivelyDeletable)
                instance_destroy();
        }
        
        with (o31_FxCharge)
            instance_destroy();
        
        with (o31_eZalfadorArm)
        {
            state = 20;
            dead = true;
            invincible = 2;
            image_index = IMAGE_CLOSED;
        }
        
        image_index = 2;
        t = 0;
        state = 60;
    }
}

if (state == 60)
{
    t++;
    
    if ((t % 10) == 0)
    {
        for (var i = 0; i < 2; i++)
        {
            var xf = x + scrIRandomRange(-48, 48);
            var yf = y + 16 + scrIRandomRange(-32, 32);
            var fx = scrFX(s31_FxExplosion1, 1/3, xf, yf);
            fx.depth = depth - 10;
        }
    }
    
    if (t >= 210)
    {
        with (o31_Mas)
        {
            scrSfx(soundZalfadorDie, 70);
            screenshake = false;
        }
        
        t = 0;
        
        with (o31_eZalfadorArm)
        {
            visible = false;
            var fx = scrFX(s31_FxExplosion1, 1/3, x, y);
            fx.depth = depth - 1;
        }
        
        image_index = 3;
        sBody = 1;
        sArm = 7;
        yHead = round((yBody - 36) + yHeadOff);
        
        with (oPlayer)
        {
            scrInputClear();
            control = false;
        }
        
        state = 65;
    }
}
else if (state == 65)
{
    t = ++t % 15;
    
    if (t == 0)
    {
        yBody += 3;
        y += 3;
        orbArmNum--;
        
        if (orbArmNum == 0)
        {
            with (o31_eZalfadorArm)
                instance_destroy();
            
            state++;
        }
    }
}
else if (state == 66)
{
    t = ++t % 120;
    
    if (t == 0)
    {
        with (o31_Mas)
        {
            if (state == STATE_GAMEPLAY)
            {
                if (global.g31_deathcount > 0)
                {
                    state = STATE_STAGE_END;
                }
                else
                {
                    blackScreen = true;
                    other.state = 67;
                }
            }
        }
    }
}
else if (state == 67)
{
    t = ++t % 240;
    
    if (t == 0)
    {
        set_yview(0);
        
        with (o31_Mas)
        {
            yCMin = 0;
            yCMax = 0;
            yCam = 0;
            blackScreen = false;
            state = STATE_GAMEPLAY;
        }
        
        var pcount = instance_number(oPlayer);
        
        for (var i = 0; i < pcount; i++)
        {
            with (instance_find(oPlayer, i))
            {
                x = 192;
                y = 128;
                
                if (pcount == 2)
                {
                    if (i == 0)
                        x -= 24;
                    else
                        x += 24;
                }
                
                xx = x;
                yy = y;
                
                for (var j = 0; j <= 20; j++)
                {
                    xOption[j] = x;
                    yOption[j] = y;
                }
                
                if (instance_exists(option))
                {
                    option.x = xOption[20];
                    option.y = yOption[20];
                }
                
                dir = 270;
                dirAim = 270;
                sDir = 4;
                sFace = 1;
                control = true;
            }
        }
        
        with (o31_eZalCoreMas)
            state = 1;
        
        instance_destroy();
    }
}
