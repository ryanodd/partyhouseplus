var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
global.solutionState = false;

with (o09__Player)
{
    if (itemType == 3)
        global.solutionState = true;
}

if (state == GAMESTATE_PLAY)
{
    if (bgmDelay > 0)
    {
        bgmDelay--;
    }
    else if (!bgmTrig)
    {
        var _bgm = sectorBGM[sector];
        
        if (_bgm != -4)
        {
            scrBGM(_bgm);
            bgmTrig = true;
        }
    }
}

rightPlayer = instance_nearest(_xv + 384, _yv + 112, o09__Player);

if (dispCount > 0)
    dispCount -= 1;

if (state == GAMESTATE_DIED)
{
    if (gameOverCount > 0)
    {
        gameOverCount -= 1;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            muteBGM();
            scrSfx(soundTransition, 80);
            scrInputClear();
            
            if (instance_exists(oGame))
                oGame.fadeOut = true;
            
            state = GAMESTATE_CONTINUE_JUMP;
        }
    }
}
else if (stageEnd)
{
    o09__Game.p1_item = -1;
    o09__Game.p2_item = -1;
    
    if (dispCount == 0)
    {
        scrSfx(soundTransition, 80);
        bgmTrig = false;
        
        with (oGame)
            fadeOut = true;
        
        if (sector == 33)
        {
            if (continued)
                scrWin(global.GOLD_WIN);
            else
                scrWin(global.CHERRY_WIN);
            
            p1_cash_win = p1_cash;
            scrSaveGame(0);
            state = GAMESTATE_ENDING_JUMP;
        }
        else
        {
            state = GAMESTATE_SHOP_PREP;
        }
        
        bossDied = false;
        stageEnd = false;
        killCount = 0;
        genCount = 0;
        
        with (oPlayer)
            instance_destroy();
    }
}
else if (state == GAMESTATE_INTRO)
{
    scrBGM(bgm09_intro);
    obj = instance_create(_xv, _yv, oDCut);
    
    with (obj)
    {
        image = s09_cutIntro;
        imageEnd = 4;
        imageLen[0] = 1;
        imageLen[1] = 2;
        imageLen[2] = 1;
        imageLen[3] = 1;
        autoPlay = true;
        skippable = true;
        var _str = scrStringSplit("intro_0", 42, 3);
        str1[0] = _str[0];
        str2[0] = _str[1];
        str3[0] = _str[2];
        _str = scrStringSplit("intro_1a", 42, 3);
        str1[1] = _str[0];
        str2[1] = _str[1];
        str3[1] = _str[2];
        _str = scrStringSplit("intro_1b", 42, 3);
        str1[2] = _str[0];
        str2[2] = _str[1];
        str3[2] = _str[2];
        _str = scrStringSplit("intro_2", 42, 3);
        str1[3] = _str[0];
        str2[3] = _str[1];
        str3[3] = _str[2];
        _str = scrStringSplit("intro_3", 42, 3);
        str1[4] = _str[0];
        str2[4] = _str[1];
        str3[4] = _str[2];
    }
    
    state = GAMESTATE_INTRO_END;
}
else if (state == GAMESTATE_INTRO_END)
{
    if (!instance_exists(oDCut))
    {
        global.roomPrev = room;
        scrExitToTitleScreen();
        instance_destroy();
    }
}
else if (state == GAMESTATE_CONTINUE_JUMP)
{
    if (scr09_GameFadeIn())
    {
        with (oPlayer)
            instance_destroy();
        
        with (o09__eGrunt)
        {
            triggerWin = false;
            instance_destroy();
        }
        
        hasSaved = false;
        alarm[0] = -1;
        alarm[1] = -1;
        alarm[2] = -1;
        alarm[3] = -1;
        subwayShake = 0;
        shakeCount = 0;
        shakeX = 0;
        shakeY = 0;
        killCount = 0;
        genCount = 0;
        areaX = 3456;
        areaY = 0;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        _xv = areaX;
        _yv = areaY;
        set_view(_xv, _yv);
        state = GAMESTATE_CONTINUE;
        stageEnd = false;
        miscCount = 60;
        p1_item = -1;
        p2_item = -1;
    }
}
else if (state == GAMESTATE_CONTINUE)
{
    if (instance_exists(oGame))
    {
        if (!oGame.fadeIn && !hasSaved)
        {
            scrSaveGame(0);
            hasSaved = true;
        }
    }
    
    var _takeInput = false;
    
    with (oGame)
    {
        if (!fadeIn && !fadeOut)
            _takeInput = true;
    }
    
    if (_takeInput)
        scrGetInput(0);
    
    if (pressUp || pressDown)
    {
        scrSfx(soundGameOverNavi, 40);
        
        if (endSel == 0)
            endSel = 1;
        else
            endSel = 0;
    }
    else if (fire2pressed)
    {
        if (endSel == 0)
            scrSfx(soundGameOverContinue, 80);
        else
            scrSfx(soundGameOverExit, 80);
        
        bgmTrig = false;
        scrInputClear();
        
        for (var i = 0; i < 6; i++)
        {
            var _x = _xv + 192 + (rand(8, 24) * i);
            var _y = _yv + 108 + 32 + (16 * endSel) + randSpace(16);
            instance_create(_x, _y, o09_BloodSplat);
        }
        
        state = GAMESTATE_CONTINUE_SELECT;
        miscCount = 60;
    }
}
else if (state == GAMESTATE_CONTINUE_SELECT)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (endSel == 0)
    {
        p1_hp = p1_hpMax;
        
        if (numPlayers == 2)
            p2_hp = p2_hpMax;
        
        p1_cash = 0;
        p2_cash = 0;
        p1_item = -1;
        p2_item = -1;
        killCount = 0;
        killCountBig = 0;
        genCount = 0;
        moveCount = 0;
        alarm[0] = -1;
        alarm[1] = -1;
        alarm[2] = -1;
        alarm[3] = -1;
        alarm[4] = -1;
        alarm[5] = -1;
        alarm[6] = -1;
        state = GAMESTATE_GAMECONTINUED;
        continued = true;
        room_restart();
    }
    else
    {
        areaX = 2688;
        areaY = 216;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        _xv = areaX;
        _yv = areaY;
        set_view(_xv, _yv);
        state = GAMESTATE_CONTINUE_ENDGAME;
        stageEnd = false;
        miscCount = tGameOver;
    }
}
else if (state == GAMESTATE_CONTINUE_ENDGAME)
{
    miscCount--;
    
    if (miscCount == (tGameOver - 30))
        scrBGM(bgm09_stingLose, false);
    else if (miscCount <= 0)
        scrExitToTitleScreen();
}
else if (state == GAMESTATE_CHARSELECT_PREP)
{
    scrBGM(bgm09_characterSelect);
    
    if (numPlayers == 1)
        p2_sel = -1;
    
    state = GAMESTATE_CHARSELECT;
}
else if (state == GAMESTATE_CHARSELECT)
{
    if (p1_char_count > 0)
    {
        p1_char_count -= 1;
    }
    else
    {
        p1_char_frame += 1;
        
        if (p1_char_frame == 1)
            p1_char_frame = 2;
        else if (p1_char_frame == 36)
            p1_char_frame = 38;
        else if (p1_char_frame == 50)
            p1_char_frame = 0;
        
        p1_char_count = 10;
    }
    
    scrGetInput(0);
    
    if (p1_ready == 0)
    {
        if (pressLeft)
        {
            scrSfx(soundCharacterSelectNavi, 40);
            p1_sel -= 1;
            
            if (p1_sel < 0)
                p1_sel = 3;
            
            if (p1_sel == p2_sel)
                p1_sel -= 1;
            
            if (p1_sel < 0)
                p1_sel = 3;
        }
        else if (pressRight)
        {
            scrSfx(soundCharacterSelectNavi, 40);
            p1_sel += 1;
            
            if (p1_sel > 3)
                p1_sel = 0;
            
            if (p1_sel == p2_sel)
                p1_sel += 1;
            
            if (p1_sel > 3)
                p1_sel = 0;
        }
    }
    
    p1_power = base_power[p1_sel];
    p1_recov = base_recov[p1_sel];
    p1_tough = base_tough[p1_sel];
    p1_throw = base_throw[p1_sel];
    
    if (global.cheatID == 1 || global.cheatID == 2)
    {
        p1_power = 2;
        p1_recov = 2;
        p1_tough = 2;
        p1_throw = 2;
    }
    
    if (p1_ready > 1)
    {
        p1_ready -= 1;
    }
    else if (p1_ready == 0)
    {
        if (fire2pressed)
        {
            scrSfx(soundPlayerActivate[p1_sel], 70);
            scrInputClear();
            p1_ready = 90;
            alarm[5] = 5;
        }
    }
    else
    {
        alarm[5] = -1;
    }
    
    if (numPlayers == 2)
    {
        if (p2_char_count > 0)
        {
            p2_char_count -= 1;
        }
        else
        {
            p2_char_frame += 1;
            
            if (p2_char_frame == 1)
                p2_char_frame = 2;
            else if (p2_char_frame == 36)
                p2_char_frame = 38;
            else if (p2_char_frame == 50)
                p2_char_frame = 0;
            
            p2_char_count = 10;
        }
        
        scrGetInput(1);
        
        if (p2_ready == 0)
        {
            if (pressLeft)
            {
                scrSfx(soundCharacterSelectNavi, 40);
                p2_sel -= 1;
                
                if (p2_sel < 0)
                    p2_sel = 3;
                
                if (p2_sel == p1_sel)
                    p2_sel -= 1;
                
                if (p2_sel < 0)
                    p2_sel = 3;
            }
            else if (pressRight)
            {
                scrSfx(soundCharacterSelectNavi, 40);
                p2_sel += 1;
                
                if (p2_sel > 3)
                    p2_sel = 0;
                
                if (p2_sel == p1_sel)
                    p2_sel += 1;
                
                if (p2_sel > 3)
                    p2_sel = 0;
            }
        }
        
        p2_power = base_power[p2_sel];
        p2_recov = base_recov[p2_sel];
        p2_tough = base_tough[p2_sel];
        p2_throw = base_throw[p2_sel];
        
        if (global.cheatID == 1 || global.cheatID == 2)
        {
            p2_power = 2;
            p2_recov = 2;
            p2_tough = 2;
            p2_throw = 2;
        }
        
        if (p2_ready > 1)
        {
            p2_ready -= 1;
        }
        else if (p2_ready == 0)
        {
            if (fire2pressed)
            {
                scrSfx(soundPlayerActivate[p2_sel], 70);
                scrInputClear();
                p2_ready = 90;
                alarm[6] = 5;
            }
        }
        else
        {
            alarm[6] = -1;
        }
        
        if (p1_ready == 1 && p2_ready == 1)
        {
            muteBGM();
            scrSfx(soundTransition, 80);
            
            if (instance_exists(oGame))
                oGame.fadeOut = true;
            
            state = GAMESTATE_GAMESTART;
        }
    }
    else if (p1_ready == 1)
    {
        muteBGM();
        scrSfx(soundTransition, 80);
        
        if (instance_exists(oGame))
            oGame.fadeOut = true;
        
        state = GAMESTATE_GAMESTART;
    }
    
    p1_type = p1_sel;
    p2_type = p2_sel;
}
else if (state == GAMESTATE_GAMESTART)
{
    if (scr09_GameFadeIn())
    {
        currLevel = 1;
        scrResetSpeedRun();
        instance_create(-48, 144, o09_PlayerEnter);
        
        if (numPlayers == 2)
        {
            obj = instance_create(-48, 176, o09_PlayerEnter);
            obj.player = 1;
        }
        
        instance_create(0, 0, o09_Map);
        areaX = 0;
        areaY = 0;
        _xv = areaX;
        _yv = areaY;
        set_view(_xv, _yv);
        obj = instance_create(400, 176, o09_npcScared);
        obj.walkSpeed = 2;
        obj = instance_create(432, 188, o09_npcScared);
        obj.walkSpeed = 3;
        obj = instance_create(416, 200, o09_npcScared);
        obj.walkSpeed = 1;
        state = GAMESTATE_PLAY;
    }
}
else if (state == GAMESTATE_GAMECONTINUED)
{
    _xv = areaX;
    _yv = areaY;
    set_view(_xv, _yv);
    
    if (instance_exists(oGame))
        oGame.fadeOut = true;
    
    if (sector < 5)
    {
        sector = 0;
        state = GAMESTATE_GAMESTART;
    }
    else if (sector < 12)
    {
        sector = 4;
        state = GAMESTATE_SHOP_END;
    }
    else if (sector < 20 || sector == 151)
    {
        sector = 11;
        state = GAMESTATE_SHOP_END;
    }
    else if (sector < 25)
    {
        sector = 18;
        state = GAMESTATE_SHOP_END;
    }
    else
    {
        sector = 24;
        state = GAMESTATE_SHOP_END;
    }
}
else if (state == GAMESTATE_SHOP_PREP)
{
    if (scr09_GameFadeIn())
    {
        scrBGM(bgm09_shop);
        areaX = 3072;
        areaY = 0;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        _xv = areaX;
        _yv = areaY;
        set_view(_xv, _yv);
        state = GAMESTATE_SHOP;
        p1_sel = 0;
        p2_sel = 0;
        p1_ready = 0;
        p2_ready = 0;
        
        if (numPlayers == 1 && p1_hp < 1)
            p1_hp = 5;
        
        if (numPlayers == 2 && p1_hp < 1 && p2_hp < 1)
        {
            p1_hp = 5;
            p2_hp = 5;
        }
    }
}
else if (state == GAMESTATE_SHOP)
{
    var _takeInput = false;
    
    with (oGame)
    {
        if (!fadeIn && !fadeOut)
            _takeInput = true;
    }
    
    if (p1_ready == 0)
    {
        if (_takeInput)
            scrGetInput(0);
        
        if (pressLeft)
        {
            scrSfx(soundShopNavi, 40);
            p1_sel -= 1;
        }
        else if (pressRight)
        {
            scrSfx(soundShopNavi, 40);
            p1_sel += 1;
        }
        
        if (p1_sel > 4)
            p1_sel = 0;
        
        if (p1_sel < 0)
            p1_sel = 4;
        
        if (fire1pressed)
        {
            scrSfx(soundShopNavi, 40);
            p1_sel = 4;
        }
        else if (fire2pressed)
        {
            if (p1_sel == 0)
            {
                if (p1_hp < p1_hpMax && p1_cash >= 5)
                {
                    scrSfx(soundItemHealth, 50);
                    p1_hp = p1_hpMax;
                    p1_cash -= 5;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p1_sel == 1 && p1_cash >= upgradePrice)
            {
                if (p1_power < 2 && !p1_powerUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p1_power += 1;
                    p1_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p1_sel == 2 && p1_cash >= upgradePrice)
            {
                if (p1_recov < 2 && !p1_recovUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p1_recov += 1;
                    p1_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p1_sel == 3 && p1_cash >= upgradePrice)
            {
                if (p1_tough < 2 && !p1_toughUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p1_tough += 1;
                    p1_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p1_sel == 4)
            {
                if (numPlayers == 2 && p2_ready == 0)
                {
                    scrSfx(soundShopReady, 50, false, false);
                    p1_ready = 1;
                }
                else
                {
                    muteBGM();
                    scrSfx(soundTransition, 80);
                    scrInputClear();
                    
                    if (instance_exists(oGame))
                        oGame.fadeOut = true;
                    
                    state = GAMESTATE_SHOP_END;
                }
            }
            else
            {
                scrSfx(soundShopNope, 45);
            }
        }
    }
    
    if (p2_ready == 0)
    {
        if (_takeInput)
            scrGetInput(1);
        
        if (pressLeft)
        {
            scrSfx(soundShopNavi, 40);
            p2_sel -= 1;
        }
        else if (pressRight)
        {
            scrSfx(soundShopNavi, 40);
            p2_sel += 1;
        }
        
        if (p2_sel > 4)
            p2_sel = 0;
        
        if (p2_sel < 0)
            p2_sel = 4;
        
        if (fire1pressed)
        {
            scrSfx(soundShopNavi, 40);
            p2_sel = 4;
        }
        else if (fire2pressed)
        {
            if (p2_sel == 0)
            {
                if (p2_hp < p2_hpMax && p2_cash >= 5)
                {
                    scrSfx(soundItemHealth, 50);
                    p2_hp = p2_hpMax;
                    p2_cash -= 5;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p2_sel == 1 && p2_cash >= upgradePrice)
            {
                if (p2_power < 2 && !p2_powerUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p2_power += 1;
                    p2_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p2_sel == 2 && p2_cash >= upgradePrice)
            {
                if (p2_recov < 2 && !p2_recovUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p2_recov += 1;
                    p2_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p2_sel == 3 && p2_cash >= upgradePrice)
            {
                if (p2_tough < 2 && !p2_toughUp)
                {
                    scrSfx(soundShopUpgrade, 50);
                    p2_tough += 1;
                    p2_cash -= upgradePrice;
                }
                else
                {
                    scrSfx(soundShopNope, 45);
                }
            }
            else if (p2_sel == 4)
            {
                if (p1_ready == 0)
                {
                    scrSfx(soundShopReady, 50, false, false);
                    p2_ready = 1;
                }
                else
                {
                    muteBGM();
                    scrSfx(soundTransition, 80);
                    scrInputClear();
                    
                    if (instance_exists(oGame))
                        oGame.fadeOut = true;
                    
                    state = GAMESTATE_SHOP_END;
                }
            }
            else
            {
                scrSfx(soundShopNope, 45);
            }
        }
    }
}
else if (state == GAMESTATE_SHOP_END)
{
    if (scr09_GameFadeIn())
    {
        state = GAMESTATE_PLAY;
        
        if (sector == 4)
        {
            currLevel = 2;
            areaX = 0;
            areaY = 488;
            areaWidth = screenWidth * 2;
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(-80, 660, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(-80, 692, o09_PlayerEnter);
                obj.player = 1;
            }
            
            instance_create(areaX, areaY, o09_Map2);
            sector = 6;
            killCount = 0;
        }
        else if (sector == 11)
        {
            currLevel = 3;
            
            if (scr09_GameFadeIn())
            {
                with (o09__Game)
                {
                    areaX = 0;
                    areaY = 864;
                    areaWidth = 576;
                }
                
                with (oPlayer)
                    instance_destroy();
                
                instance_create(-80, 1004, o09_PlayerEnter);
                
                if (numPlayers == 2)
                {
                    obj = instance_create(-80, 1036, o09_PlayerEnter);
                    obj.player = 1;
                }
                
                instance_create(areaX, areaY, o09_Map3);
                sector = 13;
                killCount = 0;
            }
        }
        else if (sector == 18)
        {
            currLevel = 4;
            
            if (scr09_GameFadeIn())
            {
                with (o09__Game)
                {
                    areaX = 0;
                    areaY = 1328;
                    areaWidth = screenWidth;
                    areaHeight = screenHeight;
                }
                
                with (oPlayer)
                    instance_destroy();
                
                instance_create(-80, 1468, o09_PlayerEnter);
                
                if (numPlayers == 2)
                {
                    obj = instance_create(-80, 1500, o09_PlayerEnter);
                    obj.player = 1;
                }
                
                instance_create(areaX, areaY, o09_Map4);
                sector = 20;
                killCount = 0;
            }
        }
        else if (sector == 24)
        {
            currLevel = 5;
            
            if (scr09_GameFadeIn())
            {
                with (o09__Game)
                {
                    areaX = 0;
                    areaY = 1728;
                    areaWidth = screenWidth * 2;
                    areaHeight = screenHeight;
                }
                
                with (oPlayer)
                    instance_destroy();
                
                instance_create(-80, 1876, o09_PlayerEnter);
                
                if (numPlayers == 2)
                {
                    obj = instance_create(-80, 1908, o09_PlayerEnter);
                    obj.player = 1;
                }
                
                instance_create(areaX, areaY, o09_Map5);
                sector = 25;
                killCount = 0;
            }
        }
    }
}
else if (state == GAMESTATE_SURVIVAL_JUMP)
{
    if (scr09_GameFadeIn())
    {
        scrBGM(bgm09_action);
        
        with (o09__eGrunt)
        {
            countsAsKill = false;
            instance_destroy();
        }
        
        areaX = 3456;
        areaY = 216;
        areaWidth = screenWidth;
        instance_create(areaX, areaY, o09_MapSurvival);
        
        with (oPlayer)
            instance_destroy();
        
        obj = instance_create(3856, 352, o09_PlayerEnter);
        obj.hspeed = -1;
        obj.endChangeX = -128;
        
        if (numPlayers == 2)
        {
            obj = instance_create(3856, 384, o09_PlayerEnter);
            obj.player = 1;
            obj.hspeed = -1;
            obj.endChangeX = -128;
        }
        
        wave = 1;
        
        with (o09_SurvivalGen)
        {
            state = 0;
            timeMax = 5940;
            time = timeMax;
            numMonsters = 3;
            numMonstersToGen = 3;
            killCount = 0;
        }
        
        state = GAMESTATE_SURVIVAL;
        survivalMode = true;
    }
}
else if (state == GAMESTATE_SURVIVAL)
{
    if (instance_exists(oPlayer))
    {
        if (p1_hp < 1 && p2_hp < 1)
        {
            state = GAMESTATE_DIED;
            survivalMode = false;
            gameOverCount = gameOverCountMax;
            
            if (numPlayers == 1)
            {
                if (wave > waveBest)
                {
                    waveBest = wave;
                    gameOverMessage = scrStringVal("survival_best", wave);
                    scrSaveGame(0);
                }
                else
                {
                    gameOverMessage = scrStringVal("survival", wave);
                }
            }
            else if (wave > waveBest2P)
            {
                waveBest2P = wave;
                gameOverMessage = scrStringVal("survival_best", waveBest2P);
                scrSaveGame(0);
            }
            else
            {
                gameOverMessage = scrStringVal("survival", wave);
            }
            
            exit;
        }
    }
}
else if (sector == 17)
{
    if (scr09_GameFadeIn())
    {
        bgmTrig = false;
        areaX = 3072;
        areaY = 976;
        areaWidth = screenWidth;
        obj = instance_create(3232, 1120, o09_PlayerAbduct);
        obj.state = 1;
        
        with (obj)
        {
            if (o09__Game.p1_type == 1)
                sprite_index = s09_pCatAbduct;
            else if (o09__Game.p1_type == 2)
                sprite_index = s09_pVictorAbduct;
            else if (o09__Game.p1_type == 3)
                sprite_index = s09_pAmyAbduct;
            
            alarm[11] = blinkToggle;
        }
        
        if (numPlayers == 2)
        {
            obj = instance_create(3264, 1120, o09_PlayerAbduct);
            obj.state = 1;
            obj.player = 1;
            
            with (obj)
            {
                if (o09__Game.p2_type == 1)
                    sprite_index = s09_pCatAbduct;
                else if (o09__Game.p2_type == 2)
                    sprite_index = s09_pVictorAbduct;
                else if (o09__Game.p2_type == 3)
                    sprite_index = s09_pAmyAbduct;
                
                alarm[11] = blinkToggle;
            }
        }
        
        sector++;
        killCount = 0;
        killCountBig = 0;
    }
}
else if (instance_exists(o09__Player))
{
    px = o09__Player.x;
    
    if (numPlayers == 2 && instance_exists(rightPlayer))
        px = rightPlayer.x;
    
    if (instance_exists(oPlayer))
    {
        if (p1_hp < 1 && p2_hp < 1 && state != -1)
        {
            state = GAMESTATE_DIED;
            gameOverCount = gameOverCountMax;
            alarm[2] = -1;
            n = rand(1, 7);
            
            if (n == 1)
            {
                gameOverMessage = scrString("game_over_hint01");
            }
            else if (n == 2)
            {
                gameOverMessage = scrString("game_over_hint02");
            }
            else if (n == 3)
            {
                gameOverMessage = scrString("game_over_hint03");
            }
            else if (n == 4)
            {
                if (sector >= 20)
                    gameOverMessage = scrString("game_over_hint04");
                else
                    gameOverMessage = scrString("game_over_hint10");
            }
            else if (n == 5)
            {
                gameOverMessage = scrString("game_over_hint05");
            }
            else if (n == 6)
            {
                gameOverMessage = scrString("game_over_hint11");
            }
            else if (p1_type == 0)
            {
                gameOverMessage = scrString("game_over_hint06");
            }
            else if (p1_type == 1)
            {
                gameOverMessage = scrString("game_over_hint07");
            }
            else if (p1_type == 2)
            {
                gameOverMessage = scrString("game_over_hint08");
            }
            else
            {
                gameOverMessage = scrString("game_over_hint09");
            }
            
            exit;
        }
        
        if (smoothScroll)
        {
            if (px <= ((_xv + 384) - threshX))
                smoothScroll = false;
        }
        
        if (numPlayers == 2 && instance_exists(leftPlayer))
        {
            if (leftPlayer.x <= _xv)
                smoothScroll = true;
        }
        
        scr09_LevelGen();
    }
}
else if (state == GAMESTATE_ENDING_JUMP)
{
    if (scr09_GameFadeIn())
    {
        areaX = 3456;
        areaY = 0;
        _xv = areaX;
        _yv = areaY;
        set_view(_xv, _yv);
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        state = GAMESTATE_ENDING;
    }
}
else if (state == GAMESTATE_ENDING)
{
    scrBGM(bgm09_intro);
    obj = instance_create(_xv, _yv, oDCut);
    
    with (obj)
    {
        if (o09__Game.continued)
            image = s09_cutEndBad;
        else
            image = s09_cutEnd;
        
        imageEnd = 2;
        imageLen[0] = 2;
        imageLen[1] = 2;
        var _str = scrStringSplit("ending_0", 42, 3);
        str1[0] = _str[0];
        str2[0] = _str[1];
        str3[0] = _str[2];
        _str = scrStringSplit("ending_1", 42, 3);
        str1[1] = _str[0];
        str2[1] = _str[1];
        str3[1] = _str[2];
        
        if (o09__Game.continued)
        {
            _str = scrStringSplit("ending_2_bad", 42, 3);
            str1[2] = _str[0];
            str2[2] = _str[1];
            str3[2] = _str[2];
            _str = scrStringSplit("ending_3_bad", 42, 3);
            str1[3] = _str[0];
            str2[3] = _str[1];
            str3[3] = _str[2];
        }
        else
        {
            _str = scrStringSplit("ending_2", 42, 3);
            str1[2] = _str[0];
            str2[2] = _str[1];
            str3[2] = _str[2];
            _str = scrStringSplit("ending_3", 42, 3);
            str1[3] = _str[0];
            str2[3] = _str[1];
            str3[3] = _str[2];
        }
    }
    
    state = GAMESTATE_ENDING_CREDITS;
    miscCount = 60;
    substate = 0;
}
else if (state == GAMESTATE_ENDING_CREDITS)
{
    if (substate == 0)
    {
        if (miscCount > 0)
            miscCount -= 1;
        else
            substate = 1;
    }
    else if (substate == 1)
    {
        if (!instance_exists(oDCut))
        {
            muteBGM();
            bgmTrig = false;
            miscCount = 30;
            obj = instance_create(_xv, _yv, oDCut);
            
            with (obj)
            {
                style = 2;
                scrollX = 192;
                scrollLines = 31;
                scrollMax = scrollLines;
                scrollCentered = true;
                scrollSpeed = 0.15;
                
                for (n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_9_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 1);
                }
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else if (!bgmTrig)
        {
            scrBGM(bgm09_end);
            bgmTrig = true;
        }
        
        if (!instance_exists(oDCut))
        {
            substate = 3;
            miscCount = 60;
        }
    }
    else if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            scrInputClear();
            scrExitToTitleScreen();
            instance_destroy();
        }
    }
}
