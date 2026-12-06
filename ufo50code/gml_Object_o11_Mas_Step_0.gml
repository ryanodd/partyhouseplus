var _eyeballOnScreen = false;

with (o11_eBoulder)
{
    if (scrOnScreen())
        _eyeballOnScreen = true;
}

with (o11_eBoulderSpawner)
{
    if (scrOnScreen())
        _eyeballOnScreen = true;
}

if (_eyeballOnScreen && lvTheme[global.g11_level] == 2)
    global.solutionState = true;
else
    global.solutionState = false;

if (tCamLerp != -1)
{
    if (tCamLerp-- == 0)
        tCamLerp = -1;
}

if (state == 0)
{
    if (lvBGM[global.g11_level] != -1 && !global.g11_bgmTrig)
    {
        var counterBGM = 150;
        
        if (global.g11_level == 0)
            counterBGM = 210;
        
        if (tBGM != -1 && tBGM++ >= counterBGM)
        {
            scrBGM(lvBGM[global.g11_level]);
            global.g11_bgmTrig = true;
        }
    }
}

if (state == 10 || state == 11)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (state == 10)
        {
            if (global.g11_level == 2)
            {
                cutsImg = s11_cutsA;
                state = 20;
            }
            else if (global.g11_level == 16 || global.g11_level == 101 || global.g11_level == 106)
            {
                cutsImg = s11_cutsB;
                state = 21;
            }
            else if (global.g11_level < 50)
            {
                room_goto(rm11_MooncatA);
            }
            else
            {
                room_goto(rm11_MooncatB);
            }
        }
        else if (global.g11_level < 50)
        {
            room_goto(rm11_MooncatA);
        }
        else
        {
            room_goto(rm11_MooncatB);
        }
    }
}
else if (state == 20)
{
    if (step < 2)
    {
        if (!global.g11_bgmTrig)
        {
            scrBGM(bgm11_stingCutscene, false);
            global.g11_bgmTrig = true;
        }
        
        if (t++ >= 30)
        {
            t = 0;
            step++;
        }
    }
    else if (step == 2)
    {
        scrGetInput(0);
        
        if (fire1pressed || fire2pressed || pressLeft || pressRight || pressUp || pressDown)
            step++;
    }
    else if (step < 8)
    {
        if (t++ >= 30)
        {
            t = 0;
            step++;
        }
    }
    else
    {
        global.g11_bgmTrig = false;
        room_restart();
    }
}
else if (state == 21)
{
    if (step < 2)
    {
        if (!global.g11_bgmTrig)
        {
            scrBGM(bgm11_stingCutscene, false);
            global.g11_bgmTrig = true;
        }
        
        if (t++ >= 30)
        {
            t = 0;
            step++;
        }
    }
    else if (step == 2)
    {
        if (t++ >= 90)
        {
            t = 0;
            step = 7;
        }
    }
    else if (step < 8)
    {
        if (t++ >= 30)
        {
            t = 0;
            step++;
        }
    }
    else
    {
        global.g11_bgmTrig = false;
        room_restart();
    }
}
else if (state == 50)
{
    for (var i = 0; i < 6; i++)
    {
        sineFish[i] += 2;
        sineFish[i] = scrWrap(sineFish[i], 360);
        xFish[i] += dsin(sineFish[i]) * 0.5;
        xFish[i]--;
        
        if (xFish[i] < 0)
            xFish[i] += 368;
    }
    
    if (step == 0)
    {
        if (t++ >= 40)
        {
            t = 0;
            step++;
        }
    }
    else if (step == 1)
    {
        if (t++ >= 15)
        {
            if (pImg == 0)
                scrSfx(sfx_transition02, 80);
            
            t = 0;
            pImg++;
            
            if (pImg >= 3)
                step++;
        }
    }
    else if (step == 2)
    {
        if (t++ >= 40)
        {
            t = 0;
            scr11_activate(0);
            
            for (var i = 0; i < global.numPlayers; i++)
            {
                playersAlive++;
                var p = instance_create((lvSpawnXa[global.g11_level] + 8) - (16 * i), lvSpawnYa[global.g11_level] + 8, o11_Player);
                
                with (p)
                {
                    skin = i;
                    pnum = i;
                    sprite_index = sIdle[skin];
                    
                    if (x > (camera_get_view_x(view_get_camera(0)) + 192))
                        face = -1;
                    
                    if (other.lvTheme[global.g11_level] == 3)
                    {
                        sprite_index = sSwim[skin];
                        image_speed = 0;
                        state = 50;
                    }
                }
            }
            
            step++;
        }
    }
    else if (step == 3)
    {
        transSiz++;
        
        if (transSiz >= 24)
        {
            step = 0;
            state = 0;
        }
    }
}
else if (state == 150)
{
    if (t++ >= 150)
    {
        t = 0;
        
        with (oPlayer)
        {
            image_speed = 0;
            state = 999;
        }
        
        state++;
    }
}
else if (state == 151)
{
    if (t == 24)
    {
        muteBGM();
        scrSfx(sfx_spawn00, 81);
    }
    
    if (t++ >= 210)
    {
        t = 0;
        
        with (oPlayer)
            instance_destroy();
        
        global.g11_collectionEgg[endType] = true;
        var allClear = true;
        
        for (var i = 0; i < 3; i++)
        {
            if (!global.g11_collectionEgg[i])
            {
                allClear = false;
                break;
            }
        }
        
        if (!allClear)
            scrWin(global.GOLD_WIN);
        else
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
        state++;
    }
}
else if (state == 152)
{
    if (t++ >= 60)
    {
        scrBGM(bgm11_stingCutscene, false);
        t = 0;
        state++;
    }
}
else if (state == 153)
{
    scrGetInput(0);
    
    if (fire1pressed || fire2pressed || pressUp || pressDown || pressLeft || pressDown)
        state++;
}
else if (state == 154)
{
    if (t++ >= 60)
    {
        t = 0;
        scrExitToTitleScreen();
    }
}

if (shake)
{
    tShake++;
    
    if (tShake < 5)
    {
        yShake = scrChoose(0, 1, 2, 3);
    }
    else if (tShake < 10)
    {
        yShake = scrIRandomRange(0, 1);
    }
    else
    {
        tShake = 0;
        yShake = 0;
        shake = false;
    }
}
