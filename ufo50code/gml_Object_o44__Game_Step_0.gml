if (!instance_exists(oGame))
    exit;

if (meatDisp < meat)
    meatDisp++;
else if (meatDisp > meat)
    meatDisp--;

if (tCantAfford)
    tCantAfford--;

if (state == STATE_INTRO)
{
    if (substate == 0)
    {
        scrBGM(bgm44_intro);
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            fontType = 1;
            fontHeight = 16;
            style = 2;
            scrollY = 232;
            skippable = true;
            slowSkip = true;
            strScroll = scrStringSplit("intro_text", 38, 0);
            scrollLines = array_length(strScroll);
            scrollMax = scrollLines;
            
            for (var i = 0; i < scrollLines; i++)
                strScroll[i] = string_even(strScroll[i], 1);
            
            scrollCentered = true;
            scrollX = 192;
            depth = other.depth - 1;
        }
        
        substate += 1;
    }
    else if (substate == 1)
    {
        if (!instance_exists(oDCut))
        {
            muteBGM();
            substate += 1;
            miscCount = 10;
        }
    }
    else if (substate == 2)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            state = STATE_GAME_START;
            substate = 0;
            oGame.fadeOut = true;
        }
    }
}
else if (state == STATE_GAME_START)
{
    if (!oGame.fadeOut)
    {
        scrBGM(bgm44_map);
        state = STATE_OVERWORLD_MAP;
        instance_create(global.g44_xMap, global.g44_yMap, o44_PlayerMap);
        areaX = 1920;
        areaY = 0;
        areaWidth = 384;
        areaHeight = 216;
        set_view(areaX, areaY);
    }
}
else if (state == STATE_TRANSITION_BACK_TO_MAP && !oGame.fadeOut && !oGame.fadeIn)
{
    room_restart();
}
else if (state == STATE_TRANSITION_START_NEW_LEVEL && !oGame.fadeOut && !oGame.fadeIn)
{
    state = STATE_BUILD_MODE;
    substate = SUBSTATE_NORMAL;
    
    if (currLevel == 0)
    {
        areaX = 1536;
        areaY = 224;
    }
    else if (currLevel == 1)
    {
        areaX = 0;
        areaY = 0;
    }
    else if (currLevel == 2)
    {
        areaX = 384;
        areaY = 0;
    }
    else if (currLevel == 3)
    {
        areaX = 768;
        areaY = 0;
    }
    else if (currLevel == 4)
    {
        areaX = 768;
        areaY = 224;
    }
    else if (currLevel == 5)
    {
        areaX = 0;
        areaY = 448;
        areaHeight = 440;
        meatStart = 60;
    }
    else if (currLevel == 6)
    {
        areaX = 1152;
        areaY = 0;
        areaWidth = 768;
    }
    else if (currLevel == 7)
    {
        areaX = 1152;
        areaY = 224;
    }
    else if (currLevel == 8)
    {
        areaX = 0;
        areaY = 224;
        areaWidth = 768;
        meatStart = 60;
    }
    else if (currLevel == 9)
    {
        areaX = 1920;
        areaY = 224;
        areaHeight = 440;
        meatStart = 80;
    }
    else if (currLevel == 10)
    {
        areaX = 1536;
        areaY = 672;
        areaWidth = 768;
        areaHeight = 440;
        meatStart = 99;
        instance_create(areaX, areaY, o44_bgMagma);
    }
    else if (currLevel == 11)
    {
        scrWin(global.GARDEN_WIN);
        areaX = 1536;
        areaY = 448;
    }
    else if (currLevel == 12)
    {
        areaX = 384;
        areaY = 448;
    }
    
    meat = meatStart;
    meatDisp = meat;
    group = 0;
    groupsTotal = 0;
    totalCavemen = 0;
    totalChickens = 0;
    upgradeSpending = 0;
    
    if (currLevel == 0)
        numWaves = 5;
    else if (currLevel == 9)
        numWaves = 15;
    else if (currLevel == 10)
        numWaves = 20;
    else if (currLevel == 11)
        numWaves = 5;
    else if (currLevel == 12)
        numWaves = 5;
    else
        numWaves = 10;
    
    var _xview = 0;
    var _yview = 0;
    var _x1 = areaX;
    var _y1 = areaY;
    var _x2 = areaX + areaWidth;
    var _y2 = areaY + areaHeight;
    
    with (o44_Path)
    {
        if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
            visible = true;
    }
    
    with (o44_Rocks)
    {
        if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
            visible = true;
    }
    
    with (o44_Bush)
    {
        if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
            visible = true;
    }
    
    with (o44_Jungle)
    {
        if (!point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
            continue;
        
        active = true;
        scr44_SetWave(num);
    }
    
    with (o44_Cave)
    {
        if (!point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
            continue;
        
        active = true;
        o44__Game.activeCave = id;
        _xview = clamp(x - 192, _x1, _x2 - 384);
        _yview = clamp(y - 112, _y1, _y2 - 216);
    }
    
    set_view(_xview, _yview);
}
else if (state == STATE_BUILD_MODE)
{
    if (tStartBuffer != -1)
    {
        if (tStartBuffer++ >= 60)
        {
            scrBGM(bgm44_stingStart, false);
            tStartBuffer = -1;
            
            if (activeCave != -4)
                instance_create(activeCave.x + 8, activeCave.y + 8, o44_Player);
            
            if (currLevel != 0 && currLevel != 11 && currLevel != 12)
            {
                with (o44__Food)
                    instance_destroy();
                
                with (o44__Fire)
                    instance_destroy();
                
                with (o44__Tower)
                    instance_destroy();
                
                with (o44__npcGranny)
                    instance_destroy();
            }
            
            with (o44__Food)
                visible = true;
            
            with (o44__Fire)
                visible = true;
            
            with (o44__Tower)
                visible = true;
            
            with (o44__npcGranny)
                visible = true;
            
            dispWave = true;
            alarm[0] = dispWaveLength;
        }
    }
}
else if (state == STATE_ATTACK_MODE)
{
    if (substate == SUBSTATE_GAME_OVER)
        exit;
    
    if (substate == SUBSTATE_NORMAL || substate == SUBSTATE_SELECTION_MENU)
    {
        if (hp <= 0)
        {
            scrBGM(bgm44_stingLose, false);
            hp = 0;
            alarm[10] = dispWaveLength + 30;
            alarm[11] = -1;
            substate = SUBSTATE_GAME_OVER;
            
            with (o44__pShot)
                instance_destroy();
            
            with (o44_Jungle)
                active = false;
            
            with (o44__Tower)
                active = false;
            
            with (o44__Enemy)
            {
                active = false;
                speed = 0;
            }
            
            with (o44_Player)
            {
                alarm[11] = -1;
                canInteract = false;
                invincibility = 0;
                state = 0;
            }
            
            scrSaveGame(0);
            exit;
        }
    }
    
    if (preWave != -1)
    {
        if (preWave++ >= 60)
        {
            mute(sfx_polyAlert01);
            
            if (wave < numWaves)
                scrBGM(bgm44_active);
            else
                scrBGM(bgm44_finalWave);
            
            preWave = -1;
            
            with (o44_Jungle)
            {
                if (active)
                    alarm[0] = 1;
            }
        }
    }
    
    if (postWave == -1)
    {
        if (instance_number(o44__Enemy) == 0)
        {
            var waveAllDone = true;
            var jungleTotal = instance_number(o44_Jungle);
            
            for (var i = 0; i < jungleTotal; i++)
            {
                var jungleTest = instance_find(o44_Jungle, i);
                
                if (jungleTest.active)
                {
                    if (jungleTest.numGroups > 0 && !jungleTest.waveDone)
                    {
                        waveAllDone = false;
                        break;
                    }
                }
            }
            
            if (waveAllDone)
            {
                muteBGM();
                postWave = 0;
                
                if (wave >= numWaves)
                    finalWave = true;
            }
        }
    }
    
    if (postWave != -1 && postWave < 100)
    {
        postWave++;
        
        if (postWave >= 90)
        {
            postWave = 100;
            
            with (o44_Cave)
            {
                bonusValue = 0;
                bonusDraw = true;
            }
            
            with (o44_Jungle)
            {
                if (active)
                {
                    with (o44__Game)
                        meat += 20;
                    
                    with (o44_Cave)
                        bonusValue += 20;
                }
            }
            
            with (o44__Food)
            {
                if (cooked < 2)
                {
                    o44__Game.meat += 5;
                    bonusValue = 5;
                    bonusDraw = true;
                }
            }
            
            meat = min(meat, 99);
        }
    }
    else if (postWave != -1)
    {
        postWave++;
        
        if (postWave >= 190)
        {
            postWave = -1;
            
            with (o44_Player)
            {
                if (state != -1)
                    state = 0;
                
                canInteract = false;
            }
            
            group = 0;
            groupsTotal = 0;
            wave++;
            state = 0;
            
            if (!finalWave)
            {
                scrBGM(bgm44_stingStart, false);
                dispWave = true;
                alarm[0] = dispWaveLength;
                substate = 0;
                
                with (o44_Jungle)
                {
                    if (active)
                        scr44_SetWave(num);
                }
            }
            else
            {
                scrBGM(bgm44_stingWin, false);
                finalWave = false;
                alarm[10] = dispWaveLength + 30;
                alarm[11] = -1;
                substate = SUBSTATE_YOU_WIN;
                
                with (o44_Player)
                {
                    alarm[11] = -1;
                    canInteract = false;
                    invincibility = 0;
                    state = 0;
                }
                
                with (o44_MapNode)
                {
                    if (level == o44__Game.currLevel && winState < 2)
                    {
                        if (o44__Game.hp < o44__Game.hpMax)
                            winState = 1;
                        else
                            winState = 2;
                        
                        o44__Game.level[level] = winState;
                        o44__Game.levelDamage[level] = min(o44__Game.hpMax - o44__Game.hp, o44__Game.levelDamage[level]);
                    }
                }
                
                scrSaveGame(0);
            }
        }
    }
}
else if (state == STATE_ENDING)
{
    if (substate == 0)
    {
        if (oGame.fadeIn)
        {
            scrBGM(bgm44_end);
            set_view(384, 896);
            miscCount = 60;
            substate += 1;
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
            scrDrawTextBoxSplit(scrString("ending_text_1"));
            
            with (oTextBox)
            {
                height = 48;
                yoff = 152;
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            if (goodEnd)
                scrDrawTextBoxSplit(scrString("ending_text_2b"));
            else
                scrDrawTextBoxOpenedSplit(scrString("ending_text_2"));
            
            with (oTextBox)
            {
                height = 48;
                yoff = 152;
            }
            
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            if (goodEnd)
                scrDrawTextBoxSplit(scrString("ending_text_3b"));
            else
                scrDrawTextBoxOpenedSplit(scrString("ending_text_3"));
            
            with (oTextBox)
            {
                height = 48;
                yoff = 152;
            }
            
            substate += 1;
        }
    }
    else if (substate == 4)
    {
        if (!instance_exists(oTextBox))
        {
            set_yview(camera_get_view_y(view_get_camera(0)) - 1);
            
            if (camera_get_view_y(view_get_camera(0)) <= 672)
            {
                set_yview(672);
                miscCount = 120;
                substate += 1;
            }
        }
    }
    else if (substate == 5)
    {
        if (!instance_exists(oTextBox))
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
                    style = 2;
                    scrollX = 216;
                    scrollLines = 35;
                    scrollMax = scrollLines;
                    scrollSpeed = 0.2;
                    
                    for (var n = 0; n < scrollLines; n++)
                        strScroll[n] = scrStringManual("game_credits_44_" + string(n + 1), 0);
                }
                
                substate += 1;
            }
        }
    }
    else if (substate == 6)
    {
        if (!instance_exists(oDCut))
        {
            substate += 1;
            oGame.fadeOut = true;
        }
    }
    else if (substate == 7)
    {
        if (oGame.fadeIn)
            scrExitToTitleScreen();
    }
}
