if (!instance_exists(oGame))
    exit;

if (state == -3)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        with (oDCut)
            instance_destroy();
        
        with (o01_IntroBG)
            instance_destroy();
        
        substate = 3;
        bgmTrig = -1;
    }
    
    if (bgmTrig != -1)
    {
        if (bgmTrig < 5)
        {
            bgmTrig++;
        }
        else
        {
            scrBGM(bgm01_intro);
            bgmTrig = -1;
        }
    }
    
    if (substate == 1)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            fontType = 0;
            fontHeight = 8;
            style = 2;
            scrollX = 128;
            scrollLines = 12;
            scrollStop = true;
            var str = scrStringSplit("intro", 28, scrollLines);
            
            for (var i = 0; i < scrollLines; i++)
                strScroll[i] = str[i];
        }
        
        substate += 1;
    }
    else if (substate == 2)
    {
        if (!instance_exists(oDCut))
        {
            with (o01_IntroBG)
            {
                sprite_index = s01_IntroBGdie;
                image_index = 0;
                image_speed = 0.05;
            }
            
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(o01_IntroBG))
        {
            muteBGM();
            bgmTrig = 0;
            state = -2;
            substate = 0;
            miscCount = 240;
            set_yview(camera_get_view_y(view_get_camera(0)) + 216);
            instance_create(camera_get_view_x(view_get_camera(0)) - 16, camera_get_view_y(view_get_camera(0)) + 128, o01_WarriorTut);
            draw_set_colour(c_white);
        }
    }
}
else if (state == -2)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        substate = 3;
        miscCount = 0;
        
        with (o01_WarriorTut)
            instance_destroy();
    }
    
    if (substate == 3)
    {
        if (!instance_exists(o01_WarriorTut))
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                state = 0;
                alarm[0] = 1;
                scrResetSpeedRun();
                oGame.fadeIn = true;
            }
        }
    }
}
else if (state == -1)
{
    scrGetInput(0);
    
    if (fire2pressed)
        scrExitToTitleScreen();
}
else if (state == 0)
{
    if (!instance_exists(o01__Player))
        exit;
    
    if (oGame.fadeIn)
        exit;
    
    scrGetInput(currPlayer);
    
    if (arrowBlink != 0)
    {
        if (arrowBlink < 0)
            arrowBlink++;
        else
            arrowBlink--;
    }
    
    playerSwap = false;
    
    if (pressLeft)
    {
        hiddenMessage = false;
        arrowBlink = -5;
        
        do
        {
            playerType -= 1;
            
            if (playerType < 0)
                playerType = 4;
        }
        until (classesAvail[playerType] == true);
        
        playerSwap = true;
    }
    else if (pressRight)
    {
        hiddenMessage = false;
        arrowBlink = 5;
        
        do
        {
            playerType += 1;
            
            if (playerType > 4)
                playerType = 0;
        }
        until (classesAvail[playerType] == true);
        
        playerSwap = true;
    }
    else if (pressUp)
    {
        if (playerType == 4 && numLives == 0)
            hiddenMessage = true;
    }
    
    if (playerSwap)
    {
        scrSfx(sfx_navi05, 10);
        
        switch (playerType)
        {
            case 0:
                o01__Player.sprite_index = s01_WarriorStand;
                break;
            
            case 1:
                o01__Player.sprite_index = s01_ArcherStand;
                break;
            
            case 2:
                o01__Player.sprite_index = s01_ScoutStand;
                break;
            
            case 3:
                o01__Player.sprite_index = s01_EngineerStand;
                break;
            
            case 4:
                o01__Player.sprite_index = s01_KamikazeStand;
                break;
        }
    }
    
    if (playerType == 1 && numLives == 89)
        global.solutionState = true;
    else
        global.solutionState = false;
    
    if (fire2pressed)
    {
        if (playerType == 1 && numLives == 90)
            global.solutionState = true;
        
        hiddenMessage = false;
        state = 1;
        o01__Player.type = playerType;
        o01__Player.frameSkip = true;
        
        with (o01__Player)
        {
            var block = instance_place(x, y, o01_PlayerBlock);
            
            if (block)
            {
                with (block)
                    instance_destroy();
            }
        }
        
        switch (playerType)
        {
            case 0:
                scrBGM(bgm01_gameplay5);
                o01__Player.reloadCountMax = 10;
                o01__Player.ammoMax = 0;
                o01__Player.ammo = o01__Player.ammoMax;
                break;
            
            case 1:
                scrBGM(bgm01_gameplay1);
                o01__Player.reloadCountMax = 40;
                o01__Player.ammoMax = 20;
                o01__Player.ammo = o01__Player.ammoMax;
                break;
            
            case 2:
                scrBGM(bgm01_gameplay4);
                scrBGM(bgm01_gameplay4);
                o01__Player.reloadCountMax = 20;
                o01__Player.ammoMax = 5;
                o01__Player.ammo = o01__Player.ammoMax;
                break;
            
            case 3:
                scrBGM(bgm01_gameplay3);
                o01__Player.reloadCountMax = 30;
                o01__Player.ammoMax = 15;
                o01__Player.ammo = o01__Player.ammoMax;
                break;
            
            case 4:
                scrBGM(bgm01_gameplay2);
                o01__Player.reloadCountMax = 10;
                o01__Player.ammoMax = 0;
                o01__Player.ammo = o01__Player.ammoMax;
                break;
        }
    }
}
else if (state == 3)
{
    substate = 0;
    set_view(vx + randSpace(1), vy + randSpace(1));
}
else if (state == 4)
{
    if (substate == 0)
    {
        if (!oGame.fadeOut)
        {
            set_view(2400, 0);
            miscCount = 60;
            substate += 1;
            var unitsSacrificed = 99 - numLives - 1;
            
            if (unitsSacrificed < CHERRY_GOAL)
                scrWin(global.CHERRY_WIN);
            else
                scrWin(global.GOLD_WIN);
            
            scrSaveGame(0);
        }
    }
    else if (substate == 1)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            scrBGM(bgm01_intro);
            var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
            
            with (obj)
            {
                image = s01_cutIntro;
                imageEnd = 3;
                imageLen[0] = 1;
                imageLen[1] = 1;
                imageLen[2] = 1;
                var getStr = scrStringSplit("ending_1", 42, 3);
                str1[0] = getStr[0];
                str2[0] = getStr[1];
                str3[0] = getStr[2];
                getStr = scrStringSplit("ending_2", 42, 3);
                str1[1] = getStr[0];
                str2[1] = getStr[1];
                str3[1] = getStr[2];
                getStr = scrStringSplit("ending_3", 42, 3);
                str1[2] = getStr[0];
                str2[2] = getStr[1];
                str3[2] = getStr[2];
            }
            
            miscCount = 120;
            substate = 2;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oDCut))
        {
            if (miscCount > 0)
                miscCount -= 1;
            else
                substate = 3;
        }
    }
    else if (substate == 3)
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            miscCount = 120;
            substate = 4;
        }
    }
    else if (substate == 4)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
            
            with (obj)
            {
                style = 3;
                fontType = 1;
                fontHeight = 16;
                scrollLines = 40;
                scrollMax = scrollLines;
                textLingerTime = 200;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_1_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            substate += 1;
        }
    }
    else if (substate == 5)
    {
        if (!instance_exists(oDCut))
        {
            instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, o01_TheEnd);
            substate += 1;
            miscCount = 60;
        }
    }
    else if (substate == 6)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            scrGetInput(0);
            
            if (fire2pressed)
                scrExitToTitleScreen();
        }
    }
}
