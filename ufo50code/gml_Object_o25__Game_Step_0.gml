if (!verify(oGame))
    exit;

for (var p = 0; p <= 1; p++)
{
    if (respawnCount[p] > 0)
    {
        if ((respawnCount[p] % 60) == 0)
            scrSfx(sfx_land00, 80);
        
        respawnCount[p] -= 1;
    }
}

if (state == 10)
{
    if (!instance_exists(oTextBox))
    {
        if (activate)
        {
            if (!versus)
                scrDrawTextBoxSplit(scrString("surrender_confirm"));
            else
                scrDrawTextBoxSplit(scrString("surrender_confirm_2p"));
            
            with (oTextBox)
            {
                yesNo = true;
                height = 48;
                currPlayer = other.surrenderingPlayer - 1;
            }
            
            oTextBox.callerID = id;
            activate = false;
            yesNoWaiting = true;
        }
        
        if (yesNoWaiting && yesNo != -1)
        {
            if (yesNo == 0)
            {
                state = 1;
                musicTrig = false;
                
                if (surrenderingPlayer == 1)
                    substate = -1;
                else
                    substate = 100;
                
                mute(sfx_fight_loop00);
                failedMissions++;
            }
            else
            {
                state = 1;
                substate = 0;
            }
            
            if (instance_exists(o25_Player))
            {
                o25_Player.menuDelay = 15;
                o25_Player.menuOn = false;
            }
            
            yesNoWaiting = false;
            yesNo = -1;
        }
    }
}
else if (state == -4)
{
    if (substate == 0)
    {
        if (!musicTrig)
        {
            scrBGM(bgm25_intro);
            musicTrig = true;
        }
        
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("intro_1"));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 1)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrString("intro_2"));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrString("intro_3"));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            muteBGM();
            musicTrig = false;
            scrSfx(sfx_transition00, 50);
            state = -2;
            oGame.fadeOut = true;
            substate += 1;
        }
    }
}
else if (state == -3 && !oGame.fadeOut && !oGame.fadeIn)
{
    state = -31;
    substate = 0;
    miscCount = 60;
    areaX = 1536;
    areaY = 0;
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
    scrDeactivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, false, true);
    scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, true);
}
else if (state == -31)
{
    scrGetInputMerged();
    
    if (substate == 0)
    {
        if (!musicTrig)
        {
            scrBGM(bgm25_briefing);
            musicTrig = true;
        }
        
        if (miscCount > 0)
            miscCount -= 1;
        else if (oGame.fadeIn == false)
            substate = 1;
    }
    else if (substate == 1)
    {
        if (mapIndex == 12)
            scrDrawTextBoxExSplit(0, 0, 368, 48, -1000, scrStringManual("game_meta_message_25_brief_1", 0), 42, 2);
        else
            scrDrawTextBoxExSplit(0, 0, 368, 48, -1000, scrString("map" + string(mapIndex) + "_intro_1"), 42, 2);
        
        substate = 2;
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            if (mapIndex == 12)
                scrDrawTextBoxOpenedExSplit(0, 0, 368, 48, -1000, scrStringManual("game_meta_message_25_brief_2", 0), 42, 2);
            else
                scrDrawTextBoxOpenedExSplit(0, 0, 368, 48, -1000, scrString("map" + string(mapIndex) + "_intro_2"), 42, 2);
            
            substate = 3;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            if (mapIndex == 12)
                scrDrawTextBoxOpenedExSplit(0, 0, 368, 48, -1000, scrStringManual("game_meta_message_25_brief_3", 0), 42, 2);
            else
                scrDrawTextBoxOpenedExSplit(0, 0, 368, 48, -1000, scrString("map" + string(mapIndex) + "_intro_3"), 42, 2);
            
            substate = 4;
        }
    }
    else if (substate == 4)
    {
        if (!instance_exists(oTextBox))
        {
            muteBGM();
            musicTrig = false;
            scrSfx(sfx_transition00, 50);
            state = -1;
            oGame.fadeOut = true;
            substate = 0;
        }
    }
}
else if (state == -2 && !oGame.fadeOut && !oGame.fadeIn)
{
    mute(sfx_fight_loop00);
    areaX = 768;
    areaY = 0;
    areaWidth = screenWidth * 2;
    areaHeight = screenHeight * 2;
    set_view(areaX + screenWidth, areaY + screenHeight);
    scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
    
    if (substate == 100)
    {
        with (o25_MapBlocker)
        {
            if (indexNum == o25__Game.mapIndex)
                instance_destroy();
        }
        
        with (o25_MapBlockerH)
        {
            if (indexNum == o25__Game.mapIndex)
                instance_destroy();
        }
        
        with (o25_MapNode)
        {
            if (indexNum == o25__Game.mapIndex)
            {
                type = 1;
                
                for (i = 0; i < 3; i++)
                {
                    obj = ant[i];
                    
                    if (verify(obj))
                        obj.sprite_index = s25_AntBlackSmall;
                }
                
                o25__Game.mapComplete[indexNum] = 1;
            }
        }
        
        var cherry = true;
        
        for (i = 0; i < (numLevels - 1); i++)
        {
            if (mapComplete[i] == 0)
                cherry = false;
        }
        
        if (cherry)
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
    }
    
    scr25_ClearMap();
    state = 0;
    substate = 0;
}
else if (state == -1 && !oGame.fadeOut && !oGame.fadeIn)
{
    mute(sfx_fight_loop00);
    state = 1;
    
    if (mapIndex == 0)
    {
        areaX = 0;
        areaY = 0;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (mapIndex == 1)
    {
        areaX = 0;
        areaY = 224;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (mapIndex == 2)
    {
        areaX = 384;
        areaY = 0;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (mapIndex == 3)
    {
        areaX = 0;
        areaY = 448;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight;
    }
    else if (mapIndex == 4)
    {
        areaX = 0;
        areaY = 672;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 5)
    {
        areaX = 384;
        areaY = 672;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 6)
    {
        areaX = 384;
        areaY = 1120;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 7)
    {
        areaX = 768;
        areaY = 448;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 8)
    {
        areaX = 0;
        areaY = 1568;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 9)
    {
        areaX = 768;
        areaY = 1344;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 3;
    }
    else if (mapIndex == 10)
    {
        areaX = 0;
        areaY = 1120;
        areaWidth = screenWidth * 1;
        areaHeight = screenHeight * 2;
    }
    else if (mapIndex == 11)
    {
        areaX = 768;
        areaY = 1136;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 1;
    }
    else if (mapIndex == 12)
    {
        areaX = 0;
        areaY = 0;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    
    set_view(areaX, areaY);
    scrDeactivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, false, true);
    scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, true);
    
    with (o25_GenFood)
    {
        if (!place_meeting(x, y, o25__Food))
            instance_create(x, y, o25__Food);
    }
    
    with (o25_GenRockBreak)
        instance_create(x, y, o25__RockBreak);
    
    with (o25_GenAntPlayer)
        instance_create(x, y, o25_Player);
    
    with (o25_GenAntBlack)
        instance_create(x, y, o25_AntBlack);
    
    with (o25_GenAntBlackS)
    {
        obj = instance_create(x, y, o25_AntBlack);
        obj.class = 1;
    }
    
    with (o25_GenAntRed)
        instance_create(x, y, o25_AntRed);
    
    with (o25_GenAntRedS)
    {
        obj = instance_create(x, y, o25_AntRed);
        obj.class = 1;
    }
    
    if (mapIndex == 12)
    {
        with (o25_GenHidden)
        {
            obj = instance_create(x, y, o25_AntRed);
            obj.class = 1;
        }
    }
    
    with (o25_GenAntBQ)
        instance_create(x, y, o25_AntBlackQueen);
    
    with (o25_GenAntBQTrapped)
        instance_create(x, y, o25__AntBQTrapped);
    
    with (o25_GenAntRQ)
    {
        obj = instance_create(x, y, o25_AntRedQueen);
        
        if (x == 1120 && y == 1456)
        {
            obj.sprite_index = s25_AntRedQoQ;
            obj.hp = 100;
        }
    }
    
    with (o25_GenSpider)
        instance_create(x, y - 16, o25__Spider);
}
else if (state == 0)
{
    if (!musicTrig)
    {
        scrBGM(bgm25_map);
        musicTrig = true;
    }
    
    if (dispMapNameCount > 0)
        dispMapNameCount -= 1;
}
else if (state == 1)
{
    if (substate == 0)
    {
        if (!musicTrig)
        {
            scrBGM(bgm25_gameplay);
            musicTrig = true;
        }
    }
    
    if (substate == -1 || substate == 100)
    {
        if (!verify(oConfirm))
            scrGetInputMerged();
        
        respawnCount[0] = 0;
        respawnCount[1] = 1;
        
        if (!musicTrig)
        {
            if (substate == 100 || versus)
                scrBGM(bgm25_stingWin, false);
            else
                scrBGM(bgm25_stingLose, false);
            
            musicTrig = true;
        }
        
        if (fire2pressed)
        {
            if (versus)
            {
                scrSfx(sfx_transition00, 50);
                state = 4;
                oGame.fadeOut = true;
            }
            else if (mapIndex == 9 && substate == 100)
            {
                with (o25_MapNode)
                {
                    if (indexNum == o25__Game.mapIndex)
                    {
                        type = 1;
                        
                        for (i = 0; i < 3; i++)
                        {
                            obj = ant[i];
                            obj.sprite_index = s25_AntBlackSmall;
                        }
                    }
                }
                
                o25__Game.mapComplete[9] = 1;
                var cherry = true;
                
                for (i = 0; i < (numLevels - 1); i++)
                {
                    if (mapComplete[i] == 0)
                        cherry = false;
                }
                
                if (cherry)
                    scrWin(global.CHERRY_WIN);
                else
                    scrWin(global.GOLD_WIN);
                
                scrSaveGame(0);
                state = 100;
                substate = 0;
                oGame.fadeOut = true;
            }
            else if (substate == 100)
            {
                musicTrig = false;
                mute(sfx_fight_loop00);
                scrSfx(sfx_transition00, 50);
                state = -2;
                oGame.fadeOut = true;
                
                if (global.cheatID == 1)
                {
                }
            }
            else if (substate == -1)
            {
                var confirm = scrGetConfirm("retry_mission", "");
                state = 11;
                substate = 0;
            }
        }
    }
    else if (!instance_exists(o25_FightCloud))
    {
        if (!versus)
        {
            if (instance_number(o25_AntBlackQueen) == 0 && instance_number(o25_Player) == 0)
            {
                if (substate == 0)
                {
                    musicTrig = false;
                    substate = -1;
                    failedMissions++;
                }
            }
            else if (instance_number(o25_Player) == 0 && instance_number(o25_AntBlack) == 0)
            {
                if (substate == 0)
                {
                    musicTrig = false;
                    substate = -1;
                    failedMissions++;
                }
            }
            else if (instance_number(o25_AntRedQueen) == 0 && instance_number(o25_AntRed) == 0)
            {
                if (substate == 0)
                {
                    musicTrig = false;
                    substate = 100;
                }
            }
        }
        else if (instance_number(o25_AntRedQueen) == 0 && instance_number(o25_AntRed) == 0 && instance_number(o25_PlayerR) == 0)
        {
            if (substate == 0)
            {
                musicTrig = false;
                substate = 100;
            }
        }
        else if (instance_number(o25_AntBlackQueen) == 0 && instance_number(o25_AntBlack) == 0 && instance_number(o25_Player) == 0)
        {
            if (substate == 0)
            {
                musicTrig = false;
                substate = -1;
            }
        }
    }
}
else if (state == 11)
{
    var confirm = scrGetConfirm("retry_mission", "");
    
    if (confirm == 0)
    {
        musicTrig = false;
        mute(sfx_fight_loop00);
        scrSfx(sfx_transition00, 50);
        state = -2;
        oGame.fadeOut = true;
    }
    else if (confirm == 1)
    {
        musicTrig = false;
        mute(sfx_fight_loop00);
        scrSfx(sfx_transition00, 50);
        state = -1;
        substate = 0;
        oGame.fadeOut = true;
        scr25_ClearMap();
    }
}
else if (state == 3 && !oGame.fadeOut && !oGame.fadeIn)
{
    state = 1;
    areaX = 1536;
    
    if (mapIndex == 2)
        areaY = 672;
    else if (mapIndex == 3)
        areaY = 896;
    else if (mapIndex == 4)
        areaY = 1120;
    else if (mapIndex == 5)
        areaY = 1344;
    else if (mapIndex == 6)
        areaY = 1568;
    else
        areaY = 448;
    
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
    scrDeactivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, false, true);
    scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, true);
    instance_create(camera_get_view_x(view_get_camera(0)) - 192, camera_get_view_y(view_get_camera(0)), o25_Poison);
    instance_create(camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)), o25_Poison);
    
    with (o25_GenFood)
    {
        if (!place_meeting(x, y, o25__Food))
            instance_create(x, y, o25__Food);
    }
    
    with (o25_GenRockBreak)
        instance_create(x, y, o25__RockBreak);
    
    with (o25_GenAntPlayer)
        instance_create(x, y, o25_Player);
    
    with (o25_GenAntPlayerR)
        instance_create(x, y, o25_PlayerR);
    
    with (o25_GenAntBlack)
        instance_create(x, y, o25_AntBlack);
    
    with (o25_GenAntBlackS)
    {
        obj = instance_create(x, y, o25_AntBlack);
        obj.class = 1;
    }
    
    with (o25_GenAntRed)
        instance_create(x, y, o25_AntRed);
    
    with (o25_GenAntRedS)
    {
        obj = instance_create(x, y, o25_AntRed);
        obj.class = 1;
    }
    
    with (o25_GenAntBQ)
        instance_create(x, y, o25_AntBlackQueen);
    
    with (o25_GenAntRQ)
        instance_create(x, y, o25_AntRedQueen);
    
    with (o25_GenSpider)
        instance_create(x, y - 16, o25__Spider);
}
else if (state == 4 && !oGame.fadeOut && !oGame.fadeIn)
{
    scrBGM(bgm25_skirmish);
    scr25_ClearMap();
    state = 2;
    substate = 0;
    areaX = 1536;
    areaY = 1792;
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
    musicTrig = false;
    scrDeactivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, false, true);
    scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), areaWidth, areaHeight, true);
}
else if (state == 100 && !oGame.fadeOut && !oGame.fadeIn)
{
    musicTrig = false;
    state = 101;
    substate = 0;
    miscCount = 60;
    areaX = 768;
    areaY = 896;
    areaWidth = screenWidth * 2;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
}
else if (state == 101)
{
    if (substate == 0)
    {
        if (!musicTrig)
        {
            scrBGM(bgm25_end);
            musicTrig = true;
        }
        
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            scrDrawTextBoxOpened(scrStringLimit("ending_1", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 1)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrStringLimit("ending_2", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrStringLimit("ending_3", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrStringLimit("ending_4", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 4)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpened(scrStringLimit("ending_5", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 5)
    {
        if (!instance_exists(oTextBox))
        {
            if (camera_get_view_x(view_get_camera(0)) < 1152)
            {
                set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            }
            else
            {
                substate += 1;
                miscCount = 60;
            }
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
            scrDrawTextBoxOpenedSplit(scrStringLimit("ending_6", 46));
            
            with (oTextBox)
            {
                yoff = 176;
                height = 32;
                drawBorder = false;
                autoClose = true;
                alignCenter = true;
                skipFrame = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 7)
    {
        if (!instance_exists(oTextBox))
        {
            muteBGM();
            state = 1001;
            oGame.fadeOut = true;
            substate = 0;
        }
    }
}
else if (state == 1001 && !oGame.fadeOut && !oGame.fadeIn)
{
    state = 1002;
    substate = 0;
    miscCount = 60;
    areaX = 1536;
    areaY = 224;
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
}
else if (state == 1002)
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
            obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
            
            with (obj)
            {
                style = 2;
                scrollX = 192;
                scrollLines = 25;
                scrollCentered = true;
                scrollSpeed = 0.18;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_25_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            substate += 1;
        }
    }
    else if (substate == 1)
    {
        if (!instance_exists(oDCut))
        {
            substate += 1;
            miscCount = 60;
        }
    }
    else if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrGetInputMerged();
        
        if (fire2pressed)
            scrExitToTitleScreen();
    }
}
