if (state == STATE_CHARACTER_SELECT)
{
    if (subState == 0)
    {
        if ((++t % 10) == 0)
        {
            blackout = false;
            subState = 1;
        }
    }
    else if (subState == 1)
    {
        if (!bgmInit)
        {
            scrBGM(bgm23_character_select);
            bgmInit = true;
        }
        
        tFlash = ++tFlash % 3;
        
        for (var i = 0; i < global.numPlayers; i++)
        {
            if (selection[i])
                continue;
            
            scrGetInput(i);
            var _naviDir = 0;
            
            if (pressLeft)
                _naviDir = -1;
            else if (pressRight)
                _naviDir = 1;
            
            if (_naviDir != 0)
            {
                scrSfx(soundCharacterSelectNavi, 50);
                var _golferCount = 5;
                
                if (specialGolfers)
                    _golferCount = 2;
                
                navi[i] += _naviDir;
                navi[i] = scrWrap(navi[i], _golferCount);
                
                while (navi[0] == navi[1])
                {
                    navi[i] += _naviDir;
                    navi[i] = scrWrap(navi[i], _golferCount);
                }
            }
            else if (fire2pressed)
            {
                scrSfx(soundCharacterSelectSelection, 60);
                global.g23_golferUsage[navi[i]]++;
                selection[i] = true;
            }
        }
        
        if (global.numPlayers == 1)
        {
            scrGetInput(1);
            
            if (fire2pressed)
            {
                scrSfx(soundCharacterSelectJumpIn, 52);
                global.numPlayers = 2;
                
                if (navi[0] != 1)
                    navi[1] = 1;
                else
                    navi[1] = 0;
            }
        }
        
        if ((global.numPlayers == 1 && selection[0]) || (global.numPlayers == 2 && selection[0] && selection[1]))
        {
            if ((++t % 60) == 0)
            {
                muteBGM();
                tFlash = 0;
                global.g23_menu = false;
                
                for (var i = 0; i < global.numPlayers; i++)
                {
                    if (specialGolfers)
                        navi[i] += 5;
                    
                    global.g23_playerGolfer[i] = navi[i];
                    mugshot[i] = navi[i];
                    
                    if (i == 1)
                        ds_grid_set(dsScore, ST_NAME, 1, scrString("player2"));
                }
                
                blackout = true;
                subState = 2;
            }
        }
    }
    else if (subState == 2)
    {
        if ((++t % 60) == 0)
        {
            event_user(EVENT_STAGE_INIT);
            scr23_SetState(STATE_STAGE_INTRO);
        }
    }
    
    exit;
}

if (state == STATE_STAGE_INTRO)
{
    if (trigSoundStageInit)
    {
        scrSfx(soundStageInit, 70);
        trigSoundStageInit = false;
    }
    
    if (t < 90)
        t++;
    else
        set_xview(max(camera_get_view_x(view_get_camera(0)) - 2, 0));
    
    tFlash = ++tFlash % 20;
    scrGetInput(0);
    
    if (fire2pressed)
    {
        var _currHole = stageSequence[global.g23_currStage];
        scrBGM(holeBGM[_currHole]);
        
        with (player[0])
        {
            camX = camera_get_view_x(view_get_camera(0));
            myTurn = true;
        }
        
        drawPlayerStats = true;
        scr23_SetState(STATE_GAMEPLAY);
    }
    
    exit;
}

if (state == STATE_GAMEPLAY)
    exit;

if (state == STATE_RESULTS_PRE)
{
    if (inRecordOrPlayback())
    {
        scr23_SetState(STATE_STAGE_POST, true);
        scr23_SetDM(DM_OFF);
        exit;
    }
    
    scrGetInputMerged();
    
    if (fire2pressed)
    {
        if (global.g23_currStage != 17)
            scrBGM(bgm23_results);
        else
            scrBGM(bgm23_resultsB);
        
        scr23_SetDM(DM_OFF);
        drawPlayerStats = false;
        
        with (o23__enemyA)
            visible = false;
        
        with (o23__enemyB)
            visible = false;
        
        with (o23_trash)
            visible = false;
        
        with (oFxDummy)
            visible = false;
        
        with (o23_FXApplause)
            visible = false;
        
        with (o23_FXConfetti)
            visible = false;
        
        with (o23_DM)
            visible = false;
        
        with (o23_Ball)
            visible = false;
        
        global.solutionState = false;
        scr23_SetState(STATE_RESULTS);
    }
    
    exit;
}

if (state == STATE_RESULTS)
{
    if (subState == 0)
    {
        if (tableSpread > 0)
        {
            tableSpread--;
        }
        else
        {
            for (var i = 0; i < 8; i++)
            {
                var _currHole = stageSequence[global.g23_currStage];
                var _score = 0;
                
                if (i < global.numPlayers)
                {
                    shotCount[i] = min(shotCount[i], 63);
                    _score = shotCount[i] - holePar[_currHole];
                }
                else
                {
                    _score = scrChoose(-1, 0, 0, 0, 1, 1, 1, 1, 2, 2, 3);
                    
                    if (holePar[_currHole] == 1)
                        _score = max(_score, 0);
                }
                
                ds_grid_set(dsScore, ST_SCORE, i, _score);
            }
            
            event_user(EVENT_SCORE_SORT);
            tableList = 0;
            textFlash = 40;
            subState = 1;
        }
    }
    else if (subState == 1)
    {
        if (textFlash > 0)
            textFlash--;
        
        if (tableList < 8)
        {
            if (tableList == 0)
                scrSfxLoop(soundScoreEntryLoop, 50);
            
            tableList += (1/3);
            
            if (tableList >= 8)
                mute(soundScoreEntryLoop);
        }
        else
        {
            scrGetInputMerged();
            
            if (fire2pressed)
            {
                tableList = 0;
                textFlash = 40;
                
                for (var i = 0; i < 8; i++)
                {
                    var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                    var _scorePrevSum = global.g23_scoreArray[_contestant];
                    var _scoreThisStage = ds_grid_get(dsScore, ST_SCORE, i);
                    ds_grid_set(dsScore, ST_SCORE_BUFFER, i, _scoreThisStage);
                    ds_grid_set(dsScore, ST_SCORE, i, _scorePrevSum);
                }
                
                if (global.g23_currStage != 0)
                    event_user(EVENT_SCORE_SORT);
                
                tStars = 0;
                subState = 2;
            }
        }
    }
    else if (subState == 2)
    {
        if (textFlash > 0)
            textFlash--;
        
        tStars = ++tStars % 60;
        
        if (tableList < 8)
        {
            if (tableList == 0)
                scrSfxLoop(soundScoreEntryLoop, 50);
            
            tableList += (1/3);
            
            if (tableList >= 8)
                mute(soundScoreEntryLoop);
        }
        else
        {
            var _transferDone = true;
            scrGetInputMerged();
            t++;
            
            if (t == 40)
                scrSfx(soundScoreCalculate, 50, false, false);
            
            if (fire2pressed)
            {
                mute(soundScoreCalculate);
                
                while (step < 4)
                {
                    for (var i = 0; i < 8; i++)
                    {
                        var _score = ds_grid_get(dsScore, ST_SCORE_BUFFER, i);
                        
                        if (round(_score) == 0)
                            continue;
                        
                        var _add = sign(_score);
                        var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                        ds_grid_add(dsScore, ST_SCORE, i, _add);
                        ds_grid_add(dsScore, ST_SCORE_BUFFER, i, -_add);
                        global.g23_scoreArray[_contestant] += _add;
                        
                        if (ds_grid_get(dsScore, ST_SCORE_BUFFER, i) != 0)
                            _transferDone = false;
                    }
                    
                    step++;
                }
                
                for (var i = 0; i < 8; i++)
                {
                    var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                    rankPre[_contestant] = i;
                }
                
                if (global.g23_currStage != 0)
                {
                    event_user(EVENT_SCORE_SORT);
                    
                    for (var i = 0; i < 8; i++)
                    {
                        var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                        
                        if (_contestant == 0 || (_contestant == 1 && global.numPlayers == 2))
                        {
                            if (i < rankPre[_contestant])
                                scrSfx(soundRankUp, 52);
                            else if (i > rankPre[_contestant])
                                scrSfx(soundRankDown, 50);
                        }
                    }
                }
                
                textFlash = 0;
                t = 0;
                step = 0;
                
                if (global.g23_currStage != 17)
                {
                    subState = 4;
                }
                else
                {
                    for (var i = 0; i < 8; i++)
                    {
                        var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                        
                        if (_contestant == 0 || (_contestant == 1 && global.numPlayers == 2))
                        {
                            var _score = global.g23_scoreArray[_contestant];
                            
                            if (_score < global.g23_bestScore)
                                global.g23_bestScore = _score;
                        }
                    }
                    
                    step = 8;
                    subState = 5;
                }
            }
            else if (t >= 40)
            {
                t = 35;
                
                for (var i = 0; i < 8; i++)
                {
                    var _score = ds_grid_get(dsScore, ST_SCORE_BUFFER, i);
                    
                    if (round(_score) == 0)
                        continue;
                    
                    var _add = sign(_score);
                    var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                    ds_grid_add(dsScore, ST_SCORE, i, _add);
                    ds_grid_add(dsScore, ST_SCORE_BUFFER, i, -_add);
                    global.g23_scoreArray[_contestant] += _add;
                    
                    if (ds_grid_get(dsScore, ST_SCORE_BUFFER, i) != 0)
                        _transferDone = false;
                }
                
                if (step++ >= 3 || _transferDone)
                {
                    mute(soundScoreCalculate);
                    textFlash = 0;
                    t = 0;
                    step = 0;
                    subState = 3;
                }
            }
        }
    }
    else if (subState == 3)
    {
        tStars = ++tStars % 60;
        scrGetInputMerged();
        
        if (fire2pressed)
        {
            for (var i = 0; i < 8; i++)
            {
                var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                rankPre[_contestant] = i;
            }
            
            if (global.g23_currStage != 0)
            {
                event_user(EVENT_SCORE_SORT);
                
                if (global.g23_currStage != 17)
                {
                    for (var i = 0; i < 8; i++)
                    {
                        var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                        
                        if (_contestant == 0 || (global.numPlayers == 2 && _contestant == 1))
                        {
                            if (i < rankPre[_contestant])
                                scrSfx(soundRankUp, 52);
                            else if (i > rankPre[_contestant])
                                scrSfx(soundRankDown, 50);
                        }
                    }
                }
            }
            
            if (global.g23_currStage != 17)
            {
                subState = 4;
            }
            else
            {
                for (var i = 0; i < 8; i++)
                {
                    var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                    
                    if (_contestant == 0 || (_contestant == 1 && global.numPlayers == 2))
                    {
                        var _score = global.g23_scoreArray[_contestant];
                        
                        if (_score < global.g23_bestScore)
                            global.g23_bestScore = _score;
                    }
                }
                
                step = 8;
                subState = 5;
            }
        }
    }
    else if (subState == 4)
    {
        if (tFlash < 60)
            tFlash++;
        
        tStars = ++tStars % 60;
        scrGetInputMerged();
        
        if (fire2pressed)
        {
            muteBGM();
            scr23_SetState(STATE_STAGE_POST, true);
        }
    }
    else if (subState == 5)
    {
        if (tFlash < 60)
            tFlash++;
        
        tStars = ++tStars % 60;
        
        if (step > 0)
        {
            if (step > 3)
            {
                if (t++ >= 30)
                {
                    step--;
                    t = 0;
                }
            }
            else if (t++ >= 60)
            {
                step--;
                t = 0;
            }
        }
        else
        {
            scrGetInputMerged();
            
            if (fire2pressed)
            {
                muteBGM();
                scr23_SetState(STATE_STAGE_POST, true);
            }
        }
    }
    
    exit;
}

if (state == STATE_STAGE_POST)
{
    if ((++t % 60) == 0)
    {
        if (global.g23_currStage < (array_length(stageSequence) - 1))
        {
            global.g23_currStage++;
            var _currHole = stageSequence[global.g23_currStage];
            
            if (ds_exists(dsScore, ds_type_grid))
            {
                ds_grid_destroy(dsScore);
                dsScore = -1;
            }
            
            room_goto(holeRoom[_currHole]);
        }
        else
        {
            var _winner = ds_grid_get(dsScore, ST_CONTESTANT_ID, 0);
            
            if (_winner == 0)
                winnerPlayer = 0;
            else if (_winner == 1 && global.numPlayers == 2)
                winnerPlayer = 1;
            
            if (winnerPlayer != -1)
            {
                if (ds_grid_get(dsScore, ST_SCORE, 0) > 0)
                {
                    endingType = 0;
                    scrWin(global.GOLD_WIN);
                }
                else
                {
                    endingType = 1;
                    scrWin(global.CHERRY_WIN);
                }
                
                scr23_SetState(STATE_WIN);
            }
            else
            {
                scr23_SetState(STATE_GAME_OVER);
            }
            
            scrSaveGame(0);
        }
    }
    
    exit;
}

if (state == STATE_WIN)
{
    if (subState == 0)
    {
        if (t == 0)
            scrBGM(bgm23_stingWin, 0);
        
        if (t < 330)
        {
            t++;
        }
        else
        {
            scrGetInputMerged();
            
            if (fire2pressed)
            {
                t = 0;
                blackout = true;
                subState = 1;
            }
        }
    }
    else if (subState == 1)
    {
        if ((++t % 20) == 0)
        {
            if (endingType == 0)
            {
                scr23_SetState(STATE_GAME_OVER);
            }
            else
            {
                scrBGM(bgm23_results);
                scr23_SetState(STATE_CREDITS, true);
            }
        }
    }
    
    exit;
}

if (state == STATE_GAME_OVER)
{
    if (t == 0)
        scrBGM(bgm23_stingLose, 0);
    
    if ((++t % 300) == 0)
        scrExitToTitleScreen();
    
    exit;
}

if (state == STATE_CREDITS)
{
    if (subState == 0)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 2;
            scrollX = 192;
            scrollLines = 30;
            scrollMax = scrollLines;
            scrollCentered = true;
            scrollSpeed = 0.15;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_23_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
            
            depth = -1000;
        }
        
        subState = 1;
    }
    else if (subState == 1)
    {
        if (!verify(oDCut))
            scrExitToTitleScreen();
    }
}
