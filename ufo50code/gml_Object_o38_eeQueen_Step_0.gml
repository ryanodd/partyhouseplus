if (camera_get_view_y(view_get_camera(0)) == -3000)
    active = true;

event_inherited();

if (!active)
    exit;

sine = (sine + 2) % 360;
ysin += (dsin(sine) * 0.2);

if (state == 0)
{
    if (tBGMTrig == 0)
    {
        scrBGM(bgm38_stingBoss, false);
        tBGMTrig = -1;
    }
    
    ydrop += (1/3);
    
    if (ydrop >= 0)
    {
        ydrop = 0;
        image_index = 4;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 90)
    {
        with (o38_Mas)
        {
            scrBGM(bgm38_boss);
            stateBGM = 1;
        }
        
        image_index = 0;
        life = 110;
        state = 10;
    }
}

if (state == 10)
{
    if (abs(xsp) > 0.1)
        xsp *= 0.95;
    else
        xsp = 0;
    
    if (ydrop > 0)
        ydrop -= 0.5;
    
    if (xsp == 0 && ydrop == 0)
    {
        if (t++ >= 30)
        {
            t = 0;
            
            while (next == nextPre)
                next = scrIRandom(2);
            
            nextPre = next;
            
            if (next == 0)
            {
                t = scrChoose(4, 5, 6, 7, 8) * 60;
                xdir *= -1;
                ufoImgSpd = 0.1;
                state = 20;
            }
            else if (next == 1)
            {
                tImg = 0;
                image_index = 3;
                state = 30;
            }
            else if (next == 2)
            {
                state = 40;
            }
        }
    }
}
else if (state == 20)
{
    if (xdir == 1)
    {
        if (x > (camera_get_view_x(view_get_camera(0)) + 192 + 48))
            xdir *= -1;
    }
    else if (x < ((camera_get_view_x(view_get_camera(0)) + 192) - 48))
    {
        xdir *= -1;
    }
    
    if (xdir == 1)
    {
        if (xsp < xspMax)
            xsp = min(xsp + 0.02, xspMax);
    }
    else if (xsp > -xspMax)
    {
        xsp = max(xsp - 0.02, -xspMax);
    }
    
    ufoImgSpd = max(0.05, abs(xsp) * 0.25);
    
    if (stateShot == 0)
    {
        if (tShot-- <= 0)
        {
            tShot = 0;
            
            while (posShot == posShotPre)
                posShot = scrIRandomRange(0, 4);
            
            posShotPre = posShot;
            stateShot++;
        }
    }
    else if (stateShot == 1)
    {
        if (tShot++ >= 20)
        {
            tShot = scrChoose(0, 30, 60, 90);
            
            if (instance_exists(oPlayer))
            {
                with (o38_Mas)
                    scrSfx(soundQueenShoot, 50);
                
                var bdir = point_direction(x + xGun[posShot], y + yGun, oPlayer.x, oPlayer.y);
                bdir += scrChoose(-20, -10, 0, 10, 20);
                
                if (bdir < 90)
                    bdir = 360;
                
                bdir = clamp(bdir, 210, 330);
                bdir = round(bdir / 10) * 10;
                var b = instance_create(x + xGun[posShot], y + yGun, o38_Bullet10);
                b.speed = 1;
                b.direction = bdir;
                b.depth = -10;
            }
            
            stateShot = 0;
        }
    }
    
    if (t-- <= 0)
    {
        if (stateShot == 0)
        {
            t = 0;
            tShot = 60;
            ufoImgSpd = 0.05;
            state = 10;
        }
    }
}
else if (state == 30)
{
    if (ydrop < 16)
        ydrop += 0.5;
    
    if (t++ >= 10)
    {
        with (o38_Mas)
            scrSfx(soundQueenGulp, 50);
        
        t = 0;
        var b = instance_create(x, y, o38_eeGooper);
        b.depth = depth - 1;
        b.xsp = scrRandomRange(0.4, 1) * scrChoose(-1, 1);
        step++;
        
        if ((step >= 4 && scrIRandomRange(0, 4) == 0) || instance_number(o38_eeGooper) >= 10)
        {
            step = 0;
            image_index = 0;
            state = 10;
        }
    }
}
else if (state == 40)
{
    ysinScale *= 0.95;
    
    if (floor(ufoImg) == 0)
    {
        ufoImg = 0;
        ufoImgSpd = 0;
        state = 41;
    }
}
else if (state == 41)
{
    ysinScale *= 0.95;
    
    if (t++ >= 75 && ysinScale < 0.1)
    {
        t = 0;
        ysinScale = 0;
        
        if (ufoImg == 0)
        {
            ufoImg = 4;
            image_index = 2;
        }
        else if (ufoImg == 4)
        {
            ufoImg = 5;
        }
        else
        {
            hurtbox = instance_create(x, y + 64, o38__hazard);
            hurtbox.damageValue = 4;
            hurtbox.deletable = false;
            hurtbox.mask_index = s38_eeQueenUfo;
            hurtbox.visible = false;
            state++;
        }
    }
}
else if (state == 42)
{
    ysp += 0.5;
    ydrop += ysp;
    
    if (ydrop >= 56)
    {
        with (o38_Mas)
        {
            scrSfx(soundQueenSlam, 85);
            screenshake = 20;
        }
        
        ydrop = 56;
        ysp = 0;
        state++;
    }
}
else if (state == 43)
{
    if (t++ >= 60)
    {
        t = 0;
        image_index = 0;
        ysinScale = 0.1;
        state++;
    }
}
else if (state == 44)
{
    ysp -= 0.1;
    ydrop += ysp;
    ydrop = max(0, ydrop);
    ysinScale *= 1.1;
    ysinScale = min(ysinScale, 1);
    
    if (t++ >= 20)
    {
        t = 0;
        
        if (ufoImg == 5)
        {
            ufoImg = 4;
            
            with (hurtbox)
                instance_destroy();
        }
        else if (ufoImg == 4)
        {
            ufoImg = 0;
            ufoImgSpd = 0.05;
        }
    }
    
    if (ydrop <= 0 && ysinScale >= 0.9 && ufoImg == 0)
    {
        ysp = 0;
        ysinScale = 1;
        state = 10;
    }
}

if (state >= 10 && state < 100)
{
    if (life <= 10)
    {
        with (o38_Mas)
        {
            muteBGM();
            stateBGM = 2;
            mute(soundQueenSlam);
            scrSfx(soundQueenDie, 80);
        }
        
        tBGMTrig = 0;
        life = -1;
        t = 0;
        image_index = 5;
        depth = 250;
        ufoImg = 0;
        ufoImgSpd = 0.2;
        stateShot = 0;
        xsp = 0;
        
        with (hurtbox)
            instance_destroy();
        
        with (o38_Bullet10)
            instance_destroy();
        
        with (o38_eeGooper)
            instance_destroy();
        
        state = 100;
    }
}
else if (state == 100)
{
    if (tBGMTrig != -1 && tBGMTrig++ >= 90)
    {
        scrBGM(bgm38_stingWin, false);
        tBGMTrig = -1;
    }
    
    yy += (1/3);
    
    if (ysinScale >= 0.1)
        ysinScale *= 0.95;
    else
        ysinScale = 0;
    
    if (yy >= (camera_get_view_y(view_get_camera(0)) + 256 + 32))
    {
        with (o38_Mas)
        {
            gameMode = MODE_OVERWORLD;
            bossClear = true;
            state = 21;
        }
        
        with (o38_Ibell)
            instance_destroy();
        
        with (o38_Bossgate)
            state = 5;
        
        instance_destroy();
    }
}

if (state == 10 || state == 20)
{
    if (tImg++ >= 30)
    {
        tImg = 0;
        image_index = (image_index + 1) % 2;
    }
}

if (ufoImgSpd != 0)
{
    ufoImg += ufoImgSpd;
    
    if (ufoImg >= 4)
        ufoImg = abs(ufoImg - 4);
}

xx += xsp;
x = round(xx);
y = floor(yy + ydrop + (ysin * ysinScale));

if (state == 42 || state == 43 || state == 44)
{
    if (verify(hurtbox))
    {
        hurtbox.x = x;
        hurtbox.y = y + 64;
    }
}
