if (!verify(oGame))
    exit;

if (skipFrame)
{
    skipFrame = false;
    exit;
}

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _cameraMoved = false;

if (!bgmTrig)
{
    if ((state == GAMESTATE_NORMAL && currLevel == 0) || state == GAMESTATE_CUSTOM_LOBBY)
    {
        scrBGM(bgm18_map);
        bgmTrig = true;
    }
    
    if (state == GAMESTATE_NORMAL && currLevel != 0)
    {
        scrBGM(bgm18_gameplay);
        bgmTrig = true;
    }
    
    if (state == GAMESTATE_CUSTOM_LEVEL_EDIT)
    {
        scrBGM(bgm18_edit);
        bgmTrig = true;
    }
}

if (state == GAMESTATE_NORMAL && currLevel == 0)
    mode = MODE_STORY;
else if (state == GAMESTATE_CUSTOM_LOBBY)
    mode = MODE_CUSTOM;

if (state == GAMESTATE_NORMAL || state == GAMESTATE_CUSTOM_LOBBY || state == GAMESTATE_CUSTOM_LEVEL_EDIT || state == GAMESTATE_CUSTOM_LEVEL_TEST)
{
    if (!visibilityTrig && !oGame.fadeIn)
    {
        scr18_Visibility(1);
        
        if (saveLevelMap)
        {
            event_user(3);
            saveLevelMap = false;
        }
    }
}

if (state == GAMESTATE_INTRO)
{
    if (!bgmTrig)
    {
        scrBGM(bgm18_intro);
        bgmTrig = true;
    }
    
    if (!instance_exists(oDCut))
    {
        muteBGM();
        bgmTrig = false;
        oGame.fadeOut = true;
        state = GAMESTATE_GOTO_OVERWORLD;
    }
}
else if (state == GAMESTATE_GAME_MENU)
{
    scrGetInput(0);
    
    if (pressUp)
    {
        menuSel--;
        scrSfx(sfx_navi01, 40);
    }
    else if (pressDown)
    {
        menuSel++;
        scrSfx(sfx_navi01, 40);
    }
    
    if (menuSel < 0)
        menuSel = 4;
    else if (menuSel > 4)
        menuSel = 0;
    
    var yesNoTextBox = false;
    
    if (fire1pressed)
    {
        with (o18_Player)
            skipFrame = true;
        
        state = prevState;
    }
    else if (fire2pressed)
    {
        if (menuSel == 0)
        {
            with (o18_Player)
                skipFrame = true;
            
            state = prevState;
        }
        else if (menuSel == 1)
        {
            state = GAMESTATE_ARE_YOU_SURE_RESTART;
            scrDrawTextBoxOpenedSplit(scrString("restart_level_warning"));
            yesNoTextBox = true;
        }
        else if (menuSel == 2)
        {
            if (undoPointExists)
            {
                state = GAMESTATE_ARE_YOU_SURE_OVERWRITE_UNDO;
                scrDrawTextBoxOpenedSplit(scrString("overwrite_undo_pt"));
                yesNoTextBox = true;
            }
            else
            {
                scrSfx(sfx_select03, 60);
                scrDrawTextBoxOpenedSplit(scrString("undo_pt_saved"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = scr18_GetTextHeight();
                }
                
                scrInputClear();
                
                with (o18__Block)
                    tBlink = 30;
                
                with (o18_Frog)
                    tBlink = 30;
                
                with (o18_Player)
                {
                    tBlink = 31;
                    skipFrame = true;
                }
                
                undoPointExists = true;
                event_user(11);
                undoPointIndex = ds_list_size(undoList) - 1;
                state = prevState;
            }
        }
        else if (menuSel == 3)
        {
            if (undoPointExists)
            {
                scrDrawTextBoxOpenedSplit(scrString("clear_undo_pt"));
                yesNoTextBox = true;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("no_undo_pt"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = scr18_GetTextHeight();
                }
            }
            
            state = GAMESTATE_ARE_YOU_SURE_CLEAR_UNDO;
        }
        else if (menuSel == 4)
        {
            if (editMode == EDIT_MODE_PLAY)
                scrDrawTextBoxOpenedSplit(scrString("exit_level_warning"));
            else
                scrDrawTextBoxOpenedSplit(scrString("exit_test_warning"));
            
            yesNoTextBox = true;
            state = GAMESTATE_ARE_YOU_SURE_EXIT_LEVEL;
        }
    }
    
    if (yesNoTextBox)
    {
        with (oTextBox)
        {
            soundNavi = sfx_navi01;
            height = scr18_GetTextHeight();
            currStr = 4;
            yesNo = true;
            opened = true;
            yesNoPosX = (x + width) - 8;
            yesNoPosY = y + height + 16;
        }
        
        oTextBox.callerID = id;
        activate = false;
        yesNoWaiting = true;
        exit;
    }
}
else if (state == GAMESTATE_GOTO_LEVEL)
{
    if (oGame.fadeIn || inRecordOrPlayback())
        event_user(2);
}
else if (state == GAMESTATE_GOTO_CUSTOM_LEVEL)
{
    if (oGame.fadeIn)
        event_user(2);
}
else if (state == GAMESTATE_GOTO_OVERWORLD)
{
    if (oGame.fadeIn || global.cheatID == 1)
    {
        _xv = 3168;
        _yv = 448;
        _cameraMoved = true;
        set_view(_xv, _yv);
        scrDeactivateRegion(areaX, areaY, areaWidth, areaHeight, false, true);
        scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
        state = GAMESTATE_NORMAL;
    }
}
else if (state == GAMESTATE_GOTO_CUSTOM_LOBBY)
{
    if (oGame.fadeIn)
    {
        _xv = 3072;
        _yv = 672;
        _cameraMoved = true;
        set_view(_xv, _yv);
        scrDeactivateOutsideViewEx(0, 0, 0);
        event_user(0);
        state = GAMESTATE_CUSTOM_LOBBY;
        substate = 0;
    }
}
else if (state == GAMESTATE_VICTORY)
{
    menuSel = 0;
    
    if (t++ >= 420)
    {
        muteBGM();
        bgmTrig = false;
        scrSfx(sfx_transition02, 80);
        t = 0;
        scr18_Visibility(0);
        
        if (currLevel > 0 && currLevel <= 50)
        {
            if (mapComplete[currLevel - 1] == 0)
                levelsCompleted += 1;
            
            mapComplete[currLevel - 1] = 1;
        }
        
        oGame.fadeOut = true;
        
        if (mode == MODE_CUSTOM)
        {
            if (editMode == EDIT_MODE_PLAY)
                scrWin(global.GARDEN_WIN);
            
            prevState = state;
            state = GAMESTATE_EXIT_CUSTOM_LEVEL;
        }
        else
        {
            scrSaveGame(0);
            prevState = state;
            state = GAMESTATE_EXIT_LEVEL;
        }
    }
}
else if (state == GAMESTATE_CUSTOM_LEVEL_EDIT)
{
    if (substate == 1)
    {
        if (!instance_exists(oTextBox))
        {
            scrGetInput(0);
            
            if (pressUp)
            {
                menuSel--;
                scrSfx(sfx_navi01, 40);
            }
            else if (pressDown)
            {
                menuSel++;
                scrSfx(sfx_navi01, 40);
            }
            else if (pressRight)
            {
                with (o18_pEdit)
                {
                    visible = true;
                    skipFrame = true;
                }
                
                substate = 0;
                menuSel = 0;
            }
            
            if (menuSel < 0)
                menuSel = 3;
            else if (menuSel > 3)
                menuSel = 0;
            
            if (yesNoWaiting && yesNo != -1)
            {
                if (yesNo == 0)
                {
                    prevState = state;
                    event_user(1);
                    
                    for (var j = 0; j < 12; j++)
                    {
                        for (var i = 0; i < 16; i++)
                            mapEdit[i + (j * 16)] = 0;
                    }
                }
                else
                {
                }
                
                yesNoWaiting = false;
                yesNo = -1;
            }
            else if (fire2pressed)
            {
                if (menuSel == 0)
                {
                    if (!instance_exists(o18_PlayerEdit))
                    {
                        scrDrawTextBoxSplit(scrString("need_a_player"));
                        
                        with (oTextBox)
                            height = scr18_GetTextHeight();
                        
                        substate = 5;
                    }
                    else
                    {
                        scrBGM(bgm18_gameplay);
                        bgmTrig = false;
                        
                        with (o18_PlayerEdit)
                        {
                            var o = instance_create(x, y, o18_Player);
                            o.visible = true;
                            visible = false;
                        }
                        
                        with (o18_PlayerEdit)
                            instance_destroy();
                        
                        o18_pEdit.visible = false;
                        state = GAMESTATE_CUSTOM_LEVEL_TEST;
                        prevState = state;
                    }
                }
                else if (menuSel == 1)
                {
                    scrDrawTextBoxSplit(scrString("erase_level_warning"));
                    
                    with (oTextBox)
                    {
                        soundNavi = sfx_navi01;
                        yesNo = true;
                        height = scr18_GetTextHeight();
                    }
                    
                    oTextBox.callerID = id;
                    yesNoWaiting = true;
                }
                else if (menuSel == 2)
                {
                    mx = 0;
                    my = 0;
                    scrOpenCurrFile();
                    deleteKey = true;
                    
                    for (var j = 0; j < 12; j++)
                    {
                        for (var i = 0; i < 16; i++)
                        {
                            if (mapEdit[i + (j * 16)] != 0)
                            {
                                deleteKey = false;
                                break;
                            }
                        }
                    }
                    
                    substate = 4;
                    alarm[4] = 20;
                    scrCloseCurrFile();
                }
                else if (menuSel == 3)
                {
                    var _emptyLevel = true;
                    
                    for (var j = 0; j < 12; j++)
                    {
                        for (var i = 0; i < 16; i++)
                        {
                            if (mapEdit[i + (j * 16)] != 0)
                                _emptyLevel = false;
                        }
                    }
                    
                    if (!instance_exists(o18_PlayerEdit) && !_emptyLevel)
                    {
                        scrDrawTextBoxSplit(scrString("need_a_player_exit"));
                        
                        with (oTextBox)
                            height = scr18_GetTextHeight();
                        
                        substate = 5;
                    }
                    else
                    {
                        scrSaveGame(0);
                        muteBGM();
                        bgmTrig = false;
                        scrSfx(sfx_transition02, 80);
                        oGame.fadeOut = true;
                        scr18_Visibility(0);
                        prevState = state;
                        state = GAMESTATE_EXIT_CUSTOM_LEVEL;
                    }
                }
            }
        }
    }
    else if (substate == 2)
    {
        scrGetInput(0);
        var menuSelP = menuSel;
        
        if (pressUp)
        {
            if (my > 686)
            {
                my -= 32;
                menuSel -= 5;
            }
            else
            {
                my = 846;
                menuSel += 25;
            }
        }
        else if (pressDown)
        {
            if (my < 846)
            {
                my += 32;
                menuSel += 5;
            }
            else
            {
                my = 686;
                menuSel -= 25;
            }
        }
        else if (pressLeft)
        {
            if (mx > 3552)
            {
                mx -= 40;
                menuSel -= 1;
            }
            else
            {
                mx = 3712;
                menuSel += 4;
            }
        }
        else if (pressRight)
        {
            if (mx < 3712)
            {
                mx += 40;
                menuSel += 1;
            }
            else
            {
                mx = 3552;
                menuSel -= 4;
            }
        }
        
        if (menuSelP != menuSel)
            scrSfx(sfx_navi01, 30);
        
        if (fire1pressed)
        {
            substate = 0;
            o18_pEdit.skipFrame = true;
            o18_pEdit.visible = true;
        }
        else if (fire2pressed)
        {
            scrSfx(sfx_land00, 31);
            substate = 0;
            
            switch (menuSel)
            {
                case 0:
                    if (o18__Game.playerType == 1)
                        o18_pEdit.sprite_index = s18_Player2Icon;
                    else
                        o18_pEdit.sprite_index = s18_PlayerIcon;
                    
                    o18_pEdit.type = 0;
                    break;
                
                case 1:
                    o18_pEdit.sprite_index = s18_BushIcon;
                    o18_pEdit.type = 1;
                    break;
                
                case 2:
                    o18_pEdit.sprite_index = s18_Flowers;
                    o18_pEdit.type = 2;
                    break;
                
                case 3:
                    o18_pEdit.sprite_index = s18_Fountain;
                    o18_pEdit.type = 3;
                    break;
                
                case 4:
                    o18_pEdit.sprite_index = s18_EraserIcon;
                    o18_pEdit.type = 4;
                    break;
                
                case 5:
                    o18_pEdit.sprite_index = s18_BlockRed1;
                    o18_pEdit.type = 5;
                    break;
                
                case 6:
                    o18_pEdit.sprite_index = s18_BlockRed2;
                    o18_pEdit.type = 6;
                    break;
                
                case 7:
                    o18_pEdit.sprite_index = s18_BlockRed3;
                    o18_pEdit.type = 7;
                    break;
                
                case 8:
                    o18_pEdit.sprite_index = s18_BlockRed4;
                    o18_pEdit.type = 8;
                    break;
                
                case 9:
                    o18_pEdit.sprite_index = s18_Block5Icon;
                    o18_pEdit.type = 9;
                    break;
                
                case 10:
                    o18_pEdit.sprite_index = s18_BlockBlack1;
                    o18_pEdit.type = 10;
                    break;
                
                case 11:
                    o18_pEdit.sprite_index = s18_BlockBlack2;
                    o18_pEdit.type = 11;
                    break;
                
                case 12:
                    o18_pEdit.sprite_index = s18_BlockBlack3;
                    o18_pEdit.type = 12;
                    break;
                
                case 13:
                    o18_pEdit.sprite_index = s18_BlockBlack4;
                    o18_pEdit.type = 13;
                    break;
                
                case 15:
                    o18_pEdit.sprite_index = s18_BlockBlue1;
                    o18_pEdit.type = 14;
                    break;
                
                case 16:
                    o18_pEdit.sprite_index = s18_BlockBlue2;
                    o18_pEdit.type = 15;
                    break;
                
                case 17:
                    o18_pEdit.sprite_index = s18_BlockBlue3;
                    o18_pEdit.type = 16;
                    break;
                
                case 18:
                    o18_pEdit.sprite_index = s18_BlockBlue4;
                    o18_pEdit.type = 17;
                    break;
                
                case 20:
                    o18_pEdit.sprite_index = s18_Rocks;
                    o18_pEdit.type = 18;
                    break;
                
                case 21:
                    o18_pEdit.sprite_index = s18_OneWayU;
                    o18_pEdit.type = 19;
                    break;
                
                case 22:
                    o18_pEdit.sprite_index = s18_OneWayD;
                    o18_pEdit.type = 20;
                    break;
                
                case 23:
                    o18_pEdit.sprite_index = s18_OneWayL;
                    o18_pEdit.type = 21;
                    break;
                
                case 24:
                    o18_pEdit.sprite_index = s18_OneWayR;
                    o18_pEdit.type = 22;
                    break;
                
                case 25:
                    o18_pEdit.sprite_index = s18_Door;
                    o18_pEdit.type = 23;
                    break;
                
                case 26:
                    o18_pEdit.sprite_index = s18_TileSwitch;
                    o18_pEdit.type = 24;
                    break;
                
                case 27:
                    o18_pEdit.sprite_index = s18_FrogIcon;
                    o18_pEdit.type = 25;
                    break;
                
                case 28:
                    o18_pEdit.sprite_index = s18_TileStar;
                    o18_pEdit.type = 26;
                    break;
                
                case 29:
                    o18_pEdit.sprite_index = s18_BlockStar;
                    o18_pEdit.type = 27;
                    break;
            }
            
            o18_pEdit.skipFrame = true;
            o18_pEdit.visible = true;
        }
    }
    else if (substate == 3)
    {
        scrGetInput(0);
        
        if (fire2pressed)
            substate = 1;
    }
    else if (substate == 4)
    {
        scrGetInput(0);
        
        if (pressUp)
        {
            my -= 1;
            
            if (my < 0)
                my = 11;
        }
        else if (pressDown)
        {
            my += 1;
            
            if (my > 11)
                my = 0;
        }
        else if (pressLeft)
        {
            mx -= 1;
            
            if (mx < 0)
                mx = 15;
        }
        else if (pressRight)
        {
            mx += 1;
            
            if (mx > 15)
                mx = 0;
        }
        
        if (fire1pressed)
        {
            alarm[4] = -1;
            codeBlink = false;
            event_user(4);
            scr18_Visibility(1);
            
            with (o18_pEdit)
                visible = false;
            
            substate = 1;
        }
        else if (fire2pressed)
        {
            mapEdit[mx + (my * 16)] += 1;
            playerExists = false;
            
            if (mapEdit[mx + (my * 16)] == EDIT_PLAYER)
            {
                for (var j = 0; j < 12; j++)
                {
                    for (var i = 0; i < 16; i++)
                    {
                        if (i == mx && j == my)
                            continue;
                        else if (mapEdit[i + (j * 16)] == EDIT_PLAYER)
                            playerExists = true;
                    }
                }
                
                if (playerExists)
                    mapEdit[mx + (my * 16)] += 1;
            }
            
            if (mapEdit[mx + (my * 16)] > 27)
                mapEdit[mx + (my * 16)] = 0;
            
            if (mapEdit[mx + (my * 16)] == EDIT_FLOWERS && my == 11)
                mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
            
            if (mapEdit[mx + (my * 16)] == EDIT_FOUNTAIN && my >= 10)
                mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
            
            if (mapEdit[mx + (my * 16)] == EDIT_FLOWERS && mx == 15)
                mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
            
            if (mapEdit[mx + (my * 16)] == EDIT_FOUNTAIN && mx >= 14)
                mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
            
            if (mx > 0)
            {
                if (my > 0)
                {
                    if (mapEdit[(mx - 1) + ((my - 1) * 16)] == EDIT_FLOWERS || mapEdit[(mx - 1) + ((my - 1) * 16)] == EDIT_FOUNTAIN)
                        mapEdit[mx + (my * 16)] = 0;
                }
                
                if (mapEdit[(mx - 1) + (my * 16)] == EDIT_FLOWERS || mapEdit[(mx - 1) + (my * 16)] == EDIT_FOUNTAIN)
                    mapEdit[mx + (my * 16)] = 0;
            }
            
            if (my > 0)
            {
                if (mapEdit[mx + ((my - 1) * 16)] == EDIT_FLOWERS || mapEdit[mx + ((my - 1) * 16)] == EDIT_FOUNTAIN)
                    mapEdit[mx + (my * 16)] = 0;
            }
            
            if (mapEdit[mx + (my * 16)] == EDIT_FLOWERS || mapEdit[mx + (my * 16)] == EDIT_FOUNTAIN)
            {
                if (mx < 15)
                {
                    if (mapEdit[mx + 1 + (my * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (my < 11)
                {
                    if (mapEdit[mx + ((my + 1) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (mx < 15 && my < 11)
                {
                    if (mapEdit[mx + 1 + ((my + 1) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
            }
            
            if (mx > 1)
            {
                if (my > 1)
                {
                    if (mapEdit[(mx - 2) + ((my - 2) * 16)] == EDIT_FOUNTAIN)
                        mapEdit[mx + (my * 16)] = 0;
                }
                
                if (my > 0)
                {
                    if (mapEdit[(mx - 2) + ((my - 1) * 16)] == EDIT_FOUNTAIN)
                        mapEdit[mx + (my * 16)] = 0;
                }
                
                if (mapEdit[(mx - 2) + (my * 16)] == EDIT_FOUNTAIN)
                    mapEdit[mx + (my * 16)] = 0;
            }
            
            if (mx > 0 && my > 1)
            {
                if (mapEdit[(mx - 1) + ((my - 2) * 16)] == EDIT_FOUNTAIN)
                    mapEdit[mx + (my * 16)] = 0;
            }
            
            if (my > 1)
            {
                if (mapEdit[mx + ((my - 2) * 16)] == EDIT_FOUNTAIN)
                    mapEdit[mx + (my * 16)] = 0;
            }
            
            if (mapEdit[mx + (my * 16)] == EDIT_FOUNTAIN)
            {
                if (mx < 14)
                {
                    if (mapEdit[mx + 2 + (my * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (mx < 14 && my < 11)
                {
                    if (mapEdit[mx + 2 + ((my + 1) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (mx < 14 && my < 10)
                {
                    if (mapEdit[mx + 2 + ((my + 2) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (my < 10)
                {
                    if (mapEdit[mx + ((my + 2) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
                
                if (mx < 15 && my < 10)
                {
                    if (mapEdit[mx + 1 + ((my + 2) * 16)] != 0)
                        mapEdit[mx + (my * 16)] = EDIT_FOUNTAIN + 1;
                }
            }
        }
    }
    else if (substate == 5)
    {
        if (!instance_exists(oTextBox))
            substate = 1;
    }
}
else if (state == GAMESTATE_ENDING)
{
    if (substate == 0)
    {
        if (t++ >= 420)
        {
            scrBGM(bgm18_intro);
            t = 0;
            _xv = 2688;
            _yv = 1344;
            _cameraMoved = true;
            set_view(_xv, _yv);
            var obj = instance_create(_xv, _yv, oDCut);
            
            if (levelsCompleted == 50)
            {
                with (obj)
                {
                    image = s18_cutEndCherry;
                    imageEnd = 4;
                    imageLen[0] = 1;
                    imageLen[1] = 1;
                    imageLen[2] = 1;
                    imageLen[3] = 1;
                    
                    for (var i = 0; i < 4; i++)
                    {
                        var s = scrStringSplit("endingB_" + string(i + 1), 42, 3);
                        str1[i] = s[0];
                        str2[i] = s[1];
                        str3[i] = s[2];
                    }
                }
            }
            else
            {
                with (obj)
                {
                    image = s18_cutEnd;
                    imageEnd = 4;
                    imageLen[0] = 1;
                    imageLen[1] = 1;
                    imageLen[2] = 1;
                    imageLen[3] = 1;
                    
                    for (var i = 0; i < 4; i++)
                    {
                        var s = scrStringSplit("ending_" + string(i + 1), 42, 3);
                        str1[i] = s[0];
                        str2[i] = s[1];
                        str3[i] = s[2];
                    }
                }
            }
            
            substate = 2;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oDCut))
        {
            var obj = instance_create(_xv, _yv, oDCut);
            
            with (obj)
            {
                style = 2;
                scrollX = 192;
                scrollLines = 29;
                scrollCentered = true;
                scrollSpeed = 0.15;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_18_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            substate += 1;
        }
    }
    else if (substate == 3)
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
        scrGetInput(0);
        
        if (fire2pressed)
            scrExitToTitleScreen();
    }
}
else if (state == GAMESTATE_ARE_YOU_SURE_RESTART)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            scrSfx(sfx_select02, 80);
            oGame.fadeOut = true;
            scr18_Visibility(0);
            state = GAMESTATE_RESTART_LEVEL;
        }
        else
        {
            state = GAMESTATE_GAME_MENU;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (state == GAMESTATE_ARE_YOU_SURE_OVERWRITE_UNDO)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            scrSfx(sfx_select03, 60);
            scrDrawTextBoxOpenedSplit(scrString("undo_pt_saved"));
            
            with (oTextBox)
            {
                currStr = 4;
                height = scr18_GetTextHeight();
            }
            
            with (o18__Block)
                tBlink = 30;
            
            with (o18_Frog)
                tBlink = 30;
            
            with (o18_Player)
            {
                tBlink = 31;
                skipFrame = true;
            }
            
            undoPointExists = true;
            event_user(11);
            undoPointIndex = ds_list_size(undoList) - 1;
            state = prevState;
        }
        else
        {
            state = GAMESTATE_GAME_MENU;
            menuSel = 2;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (state == GAMESTATE_ARE_YOU_SURE_CLEAR_UNDO)
{
    if (!undoPointExists)
    {
        if (!instance_exists(oTextBox))
            state = GAMESTATE_GAME_MENU;
    }
    else if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            scrSfx(sfx_switch01, 60);
            scrDrawTextBoxOpenedSplit(scrString("undo_step"));
            
            with (oTextBox)
            {
                currStr = 4;
                height = scr18_GetTextHeight();
            }
            
            with (o18_Player)
            {
                tBlink = 31;
                skipFrame = true;
            }
            
            event_user(5);
            state = prevState;
        }
        else
        {
            state = GAMESTATE_GAME_MENU;
            menuSel = 3;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (state == GAMESTATE_ARE_YOU_SURE_EXIT_LEVEL)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            muteBGM();
            bgmTrig = false;
            scrSfx(sfx_transition02, 80);
            oGame.fadeOut = true;
            scr18_Visibility(0);
            
            if (mode == MODE_CUSTOM)
                state = GAMESTATE_EXIT_CUSTOM_LEVEL;
            else
                state = GAMESTATE_EXIT_LEVEL;
        }
        else
        {
            state = GAMESTATE_GAME_MENU;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (state == GAMESTATE_RESTART_LEVEL)
{
    if (oGame.fadeIn)
    {
        event_user(5);
        event_user(4);
        state = prevState;
    }
}
else if (state == GAMESTATE_EXIT_LEVEL)
{
    if (oGame.fadeIn)
    {
        event_user(5);
        event_user(4);
        _xv = 3168;
        _yv = 448;
        _cameraMoved = true;
        set_view(_xv, _yv);
        areaX = 3168;
        areaY = 0;
        areaWidth = 672;
        areaHeight = 672;
        screenWidth = 384;
        screenHeight = 216;
        scrDeactivateRegion(areaX, areaY, areaWidth, areaHeight, false, true);
        scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
        
        with (o18_Player)
        {
            x = o18__Game.mapX;
            y = o18__Game.mapY;
            
            if (o18__Game.playerType == 1)
                sprite_index = s18_Player2StandD;
            else
                sprite_index = s18_PlayerStandD;
        }
        
        state = GAMESTATE_NORMAL;
        currLevel = 0;
        menuSel = 0;
    }
}
else if (state == GAMESTATE_EXIT_CUSTOM_LEVEL)
{
    if (oGame.fadeIn)
    {
        event_user(5);
        
        if (editMode == EDIT_MODE_PLAY || prevState == GAMESTATE_CUSTOM_LEVEL_EDIT)
        {
            deleteKey = true;
            
            for (var j = 0; j < 12; j++)
            {
                for (var i = 0; i < 16; i++)
                {
                    if (mapEdit[i + (j * 16)] != 0)
                    {
                        deleteKey = false;
                        mapEdit[i + (j * 16)] = 0;
                    }
                }
            }
            
            if (deleteKey)
            {
                scrOpenCurrFile();
                scrDeleteSavedItem("customLevel" + string(currLevel));
                scrCloseCurrFile();
            }
            
            event_user(1);
            _xv = 3072;
            _yv = 672;
            _cameraMoved = true;
            set_view(_xv, _yv);
            scrDeactivateOutsideViewEx(0, 0, 0);
            event_user(0);
            state = GAMESTATE_CUSTOM_LOBBY;
            substate = 0;
            currLevel = 0;
        }
        else
        {
            event_user(4);
            
            with (o18_pEdit)
                skipFrame = true;
            
            state = GAMESTATE_CUSTOM_LEVEL_EDIT;
            substate = 0;
        }
    }
}
else
{
    menuSel = 0;
}

if (justCreated)
{
    with (o18_Player)
    {
        if (o18__Game.playerType == 0)
            sprite_index = s18_PlayerStandD;
        else
            sprite_index = s18_Player2StandD;
    }
    
    justCreated = false;
}

if (currLevel == 0 && state != -3 && state != -2 && state != 12 && state != 13 && state != 200)
{
    var threshX = 160;
    var threshY = 96;
    var _xvPrev = _xv;
    var _yvPrev = _yv;
    
    with (o18_Player)
    {
        if (x < (_xv + threshX))
            _xv = x - threshX;
        else if (x > ((_xv + 384) - threshX))
            _xv = (x - 384) + threshX;
        
        if (y < (_yv + threshY))
            _yv = y - threshY;
        else if (y > ((_yv + 216) - threshY))
            _yv = (y - 216) + threshY;
    }
    
    _xv = clamp(_xv, areaX, (areaX + areaWidth) - screenWidth);
    _yv = clamp(_yv, areaY, (areaY + areaHeight) - screenHeight);
    
    if (_xv != _xvPrev)
        set_xview(_xv);
    
    if (_yv != _yvPrev)
    {
        set_yview(_yv);
        _cameraMoved = true;
    }
}

if (saveUndoMap)
{
    saveUndoMap = false;
    
    for (var j = 0; j < 12; j++)
    {
        for (var i = 0; i < 16; i++)
        {
            var obj = instance_position(_xv + 120 + (i * 16), _yv + 24 + (j * 16), o18__Block);
            
            if (instance_exists(obj))
            {
                if (mapUndoTemp[i + (j * 16)] != (obj.color * obj.val))
                    saveUndoMap = true;
            }
        }
    }
}

if (saveUndoMap)
    saveUndoMap = false;

scr18_SetDepth(_yv, _cameraMoved);
