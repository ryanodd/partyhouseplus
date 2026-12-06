if (!stageInitiated)
{
    if (!inLobby)
        event_user(EVENT_INIT_STAGE);
    
    stageInitiated = true;
}

if (state == 0 && !screenClear && !multiScroll)
{
    var _camera_mode = global.g16_camera_mode;
    
    if (_camera_mode == UnknownEnum.Value_0 || _camera_mode == UnknownEnum.Value_1)
    {
        var _yview = camera_get_view_y(view_get_camera(0));
        
        with (oEnemy)
        {
            if (y < _yview || y >= (_yview + 224))
                instance_destroy();
        }
    }
    
    if (_camera_mode == UnknownEnum.Value_0 || _camera_mode == UnknownEnum.Value_2)
    {
        var _xview = camera_get_view_x(view_get_camera(0));
        
        with (oEnemy)
        {
            if (x < _xview || x >= (_xview + 384))
                instance_destroy();
        }
    }
    
    screenClear = true;
}

if (state == 0 && !screenClear && global.g16_lvCurr == 30)
{
    with (oEnemy)
    {
        if (y < 1120 || (x < 1536 && y < 1792))
            instance_destroy();
    }
    
    screenClear = true;
}

with (o16_eSiner)
{
    if (!init)
        event_user(EVENT_INIT);
}

if (tChainBlock != -1)
{
    if (tChainBlock++ >= 4)
    {
        scrSfx(soundChainBlock, 50);
        tChainBlock = 0;
        var chainBlockTot = instance_number(o16_ChainBlock);
        var n = 0;
        
        for (var i = 0; i < chainBlockTot; i++)
        {
            var thisChainBlock = instance_find(o16_ChainBlock, i);
            
            if (thisChainBlock.armed)
            {
                chainBlockArray[n] = thisChainBlock;
                n++;
            }
        }
        
        var chainEnd = true;
        
        for (var i = 0; i < n; i++)
        {
            with (chainBlockArray[i])
            {
                for (var j = 0; j < 4; j++)
                {
                    var b = instance_position(x + 8 + lengthdir_x(16, 90 * j), y + 8 + lengthdir_y(16, 90 * j), o16_ChainBlock);
                    
                    if (instance_exists(b))
                    {
                        b.armed = true;
                        chainEnd = false;
                    }
                }
                
                var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
                fx.depth = 50;
                instance_destroy();
            }
        }
        
        if (chainEnd)
            tChainBlock = -1;
    }
}

if (state == 0)
{
    if (tRespawn != -1)
    {
        if (tRespawn > 0)
        {
            tRespawn--;
        }
        else
        {
            with (oEnemy)
                instance_destroy();
            
            blackScreen = true;
            
            if (global.cheatID == 1)
            {
                scr16_Init();
                room_goto(rm16_Warptank);
                exit;
            }
            else if (room != rm16_Warptank)
            {
                state = 90;
            }
            else
            {
                tRespawn = 15;
                state = 91;
            }
        }
    }
}

if (state == 90)
{
    scrGetInput(0);
    
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 50);
        
        if (menuSel == 0)
            menuSel = 1;
        else
            menuSel = 0;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSelect, 60);
        tRespawn = 30;
        state = 91;
    }
}
else if (state == 91)
{
    if (tRespawn-- <= 0)
    {
        if (menuSel == 0)
        {
            room_restart();
        }
        else
        {
            global.g16_lvCurr = 100;
            global.g16_lvCurrTime = 0;
            global.g16_xCP = -1;
            global.g16_yCP = -1;
            room_goto(rm16_Warptank);
        }
    }
}

if (state == 150)
{
    scrGetInput(0);
    var _menuSelPrev = menuSel;
    
    if (pressUp)
        menuSel--;
    else if (pressDown)
        menuSel++;
    
    if (menuSel != _menuSelPrev)
        menuSel = scrWrap(menuSel, LEVEL_COUNT - 1);
    
    if (fire2pressed)
        state = 151;
}
else if (state == 151)
{
    if (t++ >= 30)
    {
        global.g16_lvCurr = levelSelector[menuSel];
        room_goto(lvRoom[global.g16_lvCurr]);
    }
}

if (tStart != -1)
{
    if (tStart-- == 0)
    {
        if (inLobby)
        {
            if (global.g16_yHub < 224)
            {
                scrBGM(bgm16_tower);
                bgmCurr = 1;
            }
            else if (global.g16_yHub > 1344 || (global.g16_xHub < 768 && global.g16_yHub > 896))
            {
                scrBGM(bgm16_bellows);
                bgmCurr = 3;
            }
            else
            {
                scrBGM(bgm16_hub);
                bgmCurr = 0;
            }
        }
        else if (lvBGM[global.g16_lvCurr] != -1)
        {
            scrBGM(lvBGM[global.g16_lvCurr]);
        }
        
        tStart = -1;
        
        with (oPlayer)
            active = true;
    }
}

if (state == 50)
{
    if (t++ >= 60)
    {
        scrSfx(soundHubTransform, 80);
        t = 0;
        
        if (global.g16_cs == 6)
            t = -60;
        
        state++;
    }
}
else if (state == 51)
{
    if (global.g16_cs != 5)
        set_yview(yv + scrChoose(-1, 0, 0, 0, 1));
    
    if (t++ >= 90)
    {
        t = 0;
        set_yview(yv);
        state++;
    }
}
else if (state == 52)
{
    if (t++ >= 160)
    {
        mute(soundHubTransform);
        
        if (global.g16_cs == 2)
            global.g16_cs = 3;
        else
            global.g16_cs = -1;
        
        room_restart();
    }
    
    if (t == 100)
        blackScreen = true;
}

if (state == 80)
{
    if (t++ >= 5)
    {
        if (step == 0)
            scrSfx(soundElevator, 50, true);
        
        t = 0;
        
        with (o16_IntroPad)
            y -= 8;
        
        with (oPlayer)
        {
            y -= 8;
            scr16_TankUpdate();
        }
        
        if (step++ >= 7)
        {
            mute(soundElevator);
            step = 0;
            tStart = 30;
            state = 0;
        }
    }
}

if (state == 200)
{
    if (finalCoffee != -4)
    {
        if (!instance_exists(finalCoffee))
        {
            if (t == 0)
            {
                muteBGM();
                global.g16_bossClear = UnknownEnum.Value_3;
                
                with (oPlayer)
                {
                    active = false;
                    scrInputClear();
                }
            }
            
            if (t++ >= 120)
            {
                t = 0;
                blackScreen = true;
                
                with (oPlayer)
                    instance_destroy();
                
                endType = 0;
                state = 205;
            }
        }
    }
}
else if (state == 201)
{
    blackScreen = true;
    endType = 1;
    state = 205;
}
else if (state == 205)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (endType == 0)
            scrWin(global.GOLD_WIN);
        else if (endType == 1)
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
        state = 210;
    }
}
else if (state == 210)
{
    if (bgmCurr != 99)
    {
        scrBGM(bgm16_ending);
        bgmCurr = 99;
    }
    
    if (substate == 0 || substate == 1)
    {
        if (tImg++ >= 15)
        {
            tImg = 0;
            
            if (imgFade < 2)
                imgFade++;
        }
    }
    
    if (substate == 0)
    {
        if (t++ >= 5)
        {
            t = 0;
            var currArray = strEndingA;
            
            if (endType == 1)
                currArray = strEndingB;
            
            var strLengthTot = string_length(currArray[currString][currPage]);
            
            if (currChar < strLengthTot)
            {
                str[currString] += string_char_at(currArray[currString][currPage], currChar + 1);
                currChar++;
            }
            else if (currString == 0)
            {
                currChar = 0;
                currString++;
            }
            else
            {
                substate++;
            }
        }
    }
    else if (substate == 1)
    {
        var waitTime;
        
        if (currPage == 2)
            waitTime = 500;
        else
            waitTime = 300;
        
        if (t++ >= waitTime)
        {
            t = 0;
            tImg = 0;
            currString = 0;
            currChar = 0;
            imgFade--;
            str[0] = "";
            str[1] = "";
            substate = 2;
        }
    }
    else if (substate == 2)
    {
        if (tImg++ >= 15)
        {
            tImg = 0;
            
            if (imgFade > 0)
            {
                imgFade--;
            }
            else
            {
                currPage++;
                
                if (currPage < 3)
                    substate = 0;
                else
                    substate = 9;
            }
        }
    }
    else if (substate == 9)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            depth = -200;
            style = 2;
            scrollX = 192;
            scrollLines = 30;
            scrollCentered = true;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_16_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        substate = 10;
    }
    else if (substate == 10)
    {
        if (!ver(oDCut))
            scrExitToTitleScreen();
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
