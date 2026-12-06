if (global.gv08_debugMax)
{
    with (o08_Ufo)
        godmode = true;
    
    debugPowerShot = true;
}

var _nextStageTrig = false;

if (radarState == RADAR_OPENING || radarState == RADAR_CLOSING)
{
    if ((++tRadar % 4) == 0)
    {
        if (radarState == RADAR_OPENING)
            radarState = RADAR_OPEN;
        else if (radarState == RADAR_CLOSING)
            radarState = RADAR_CLOSED;
    }
}

if (state == GAMESTATE_INTRO)
{
    var _endIntro = false;
    scrGetInput(0);
    
    if (fire2pressed)
        _endIntro = true;
    
    with (o08_IntroCrane)
    {
        if (state == 4)
            _endIntro = true;
    }
    
    if (_endIntro)
    {
        mute(soundIntroCraneLoop);
        scrInputClear();
        
        with (o08_IntroCrane)
            instance_destroy();
        
        with (o08_IntroUFO)
            instance_destroy();
        
        state = GAMESTATE_BLACK_BUFFER;
    }
}

if (state == GAMESTATE_BLACK_BUFFER)
{
    if ((++t % 30) == 0)
    {
        event_user(EVENT_ROOM_INIT);
        scrResetSpeedRun();
        state = GAMESTATE_TRANSITION;
    }
}

if (state == GAMESTATE_TRANSITION)
{
    if (tranState == 0)
    {
        if ((++tTran % 20) == 0)
        {
            scrBGM(stageBGM[global.gv08_stage]);
            strExtraLives = string_format(global.gv08_lives, 2, 0);
            strExtraLives = string_replace_all(strExtraLives, " ", "0");
            tranState = 1;
        }
    }
    else if (tranState == 1)
    {
        if ((++tTran % 2) == 0)
        {
            if (sizTran > 0)
            {
                sizTran -= 16;
            }
            else
            {
                sizTran = 0;
                
                if (global.gv08_wave == 0 && runIsabellChat)
                {
                    runIsabellChat = false;
                    
                    if (global.gv08_stage < 5)
                    {
                        scr08_setDisplay(DISPLAY_ISABELL);
                        state = GAMESTATE_ISABELL_INTRO;
                    }
                    else
                    {
                        scr08_setDisplay(DISPLAY_NOISE);
                        state = GAMESTATE_BOSS_POST;
                    }
                }
                else
                {
                    if (global.gv08_stage < 5)
                        scr08_setDisplay(DISPLAY_WAVE_START);
                    else
                        scr08_setDisplay(DISPLAY_BONUS_START);
                    
                    if (global.gv08_wave == 4)
                        state = GAMESTATE_WAVE_POST_2;
                    else
                        state = GAMESTATE_WAVE_PRE;
                }
            }
        }
    }
    else if (tranState == 2 || tranState == 3)
    {
        if ((++tTran % 2) == 0)
        {
            if (sizTran < 192)
            {
                sizTran += 16;
            }
            else if (tranState == 2)
            {
                global.gv08_wave = 0;
                event_user(EVENT_ROOM_CLEAR);
                event_user(EVENT_ROOM_INIT);
                state = GAMESTATE_TRANSITION;
            }
        }
    }
}
else if (state == GAMESTATE_WAVE_PRE)
{
    if ((++t % 90) == 0)
    {
        displayMetaMessage = false;
        spawnCount = 0;
        hitCount = 0;
        
        if (global.gv08_stage < 5)
            scr08_setDisplay(DISPLAY_NOISE);
        else
            scr08_setDisplay(DISPLAY_BONUS_COUNTER);
        
        if (radarState == RADAR_CLOSED)
            radarState = RADAR_OPENING;
        
        state = GAMESTATE_WAVE_ACTIVE;
    }
}
else if (state == GAMESTATE_WAVE_ACTIVE)
{
    if (global.gv08_stage < 5)
    {
        if (tWave++ == 25)
        {
            tWave = 0;
            scr08_wave(global.gv08_stage, global.gv08_wave, stepWave);
            stepWave++;
            
            if (stepWave == 50)
                state = GAMESTATE_WAVE_POST_1;
        }
    }
    else
    {
        if (bonusAnim++ >= 19)
            bonusAnim = 0;
        
        if (balloonWave < 6)
        {
            if (tWave++ >= 30)
            {
                tWave = 0;
                
                if (balloonCount < 8)
                {
                    if (balloonCount == 0)
                    {
                        dsBalloon = ds_list_create();
                        
                        for (var i = 1; i < 8; i++)
                            ds_list_set(dsBalloon, i, 0);
                        
                        ds_list_set(dsBalloon, 0, 1);
                        
                        if (bonusLevel >= 2)
                            ds_list_set(dsBalloon, 1, 1);
                        
                        if (bonusLevel >= 3)
                        {
                            ds_list_set(dsBalloon, 2, 1);
                            ds_list_set(dsBalloon, 3, 1);
                        }
                        
                        if (bonusLevel == 4)
                        {
                            ds_list_set(dsBalloon, 4, 1);
                            ds_list_set(dsBalloon, 5, 1);
                            ds_list_set(dsBalloon, 6, 1);
                            ds_list_set(dsBalloon, 7, 1);
                        }
                        
                        ds_list_shuffle(dsBalloon);
                    }
                    
                    var balloon = scr08_spawn(scrIRandomRange(0, 5), scrIRandomRange(0, 3), 30);
                    
                    if (ds_list_find_value(dsBalloon, balloonCount) == 1)
                    {
                        with (balloon)
                        {
                            sprite_index = s08_balloonB;
                            pointsWorth = 3;
                            shrapnel = 10;
                        }
                    }
                    
                    balloonCount++;
                    
                    if (balloonCount >= 8)
                    {
                        ds_list_destroy(dsBalloon);
                        balloonCount = 0;
                        balloonWave++;
                    }
                    
                    if (bPoints == BONUS_SCORE_MAX)
                        balloonWave = 6;
                }
            }
        }
        else if (balloonWave == 6)
        {
            if (instance_number(oEnemy) == 0)
            {
                if (tWave++ >= 60)
                {
                    tWave = 0;
                    
                    if (bPoints < 50)
                    {
                        balloonWave = 10;
                    }
                    else
                    {
                        muteBGM();
                        scr08_setDisplay(DISPLAY_BONUS_WIN);
                        scrWin(global.GARDEN_WIN);
                        global.gv08_lives++;
                        strExtraLives = string_format(global.gv08_lives, 2, 0);
                        strExtraLives = string_replace_all(strExtraLives, " ", "0");
                        balloonWave = 20;
                    }
                }
            }
        }
        else if (balloonWave == 10)
        {
            tWave += 0.005;
            bPoints -= tWave;
            
            if (bPoints <= 0)
            {
                tWave = 0;
                bPoints = 0;
                balloonWave++;
            }
        }
        else if (balloonWave == 11)
        {
            if (tWave++ >= 30)
            {
                muteBGM();
                scr08_setDisplay(DISPLAY_BONUS_LOSE);
                tWave = 0;
                balloonWave++;
            }
        }
        else if (balloonWave == 12)
        {
            if (tWave++ >= 95)
            {
                with (o08_Wall)
                    image_index = 0;
                
                global.gv08_stage = stagePre;
                _nextStageTrig = true;
            }
        }
        else if (balloonWave == 20)
        {
            if (tWave++ >= 95)
            {
                with (o08_Wall)
                    image_index = 0;
                
                global.gv08_stage = stagePre;
                _nextStageTrig = true;
            }
        }
    }
}
else if (state == GAMESTATE_WAVE_POST_1)
{
    if (instance_number(oEnemy) == 0)
    {
        if ((++t % 30) == 0)
        {
            var _score = floor((hitCount / spawnCount) * 100);
            perScore[global.gv08_wave] = _score;
            
            if (_score == 0)
                scr08_setDisplay(DISPLAY_WAVE_RESULTS_0);
            else if (_score == 100)
                scr08_setDisplay(DISPLAY_WAVE_RESULTS_100);
            else
                scr08_setDisplay(DISPLAY_WAVE_RESULTS_OK);
            
            var _scoreSlot = (global.gv08_stage * 4) + global.gv08_wave;
            global.gv08_score[_scoreSlot] = _score;
            
            if (global.gv08_stage == 0 && global.gv08_wave == 0 && _score == 50)
                displayMetaMessage = true;
            
            state = GAMESTATE_WAVE_POST_2;
        }
    }
}
else if (state == GAMESTATE_WAVE_POST_2)
{
    if ((++t % 90) == 0)
    {
        global.gv08_wave++;
        stepWave = 0;
        
        if (global.gv08_wave < 4)
        {
            scr08_setDisplay(DISPLAY_WAVE_START);
            state = GAMESTATE_WAVE_PRE;
        }
        else
        {
            scr08_setDisplay(DISPLAY_NOISE);
            
            if (radarState == RADAR_OPEN)
                radarState = RADAR_CLOSING;
            
            with (o08_BG_A)
                state = 1;
            
            with (oPlayer)
            {
                spriteFree = false;
                image_index = 7;
            }
            
            state = GAMESTATE_BOSS_PRE;
        }
    }
}
else if (state == GAMESTATE_BOSS_START)
{
    muteBGM();
    scrSfx(soundBossWarpIn, 80);
    scr08_setDisplay(DISPLAY_BOSS_HP);
    bossSpawn = instance_create(96, 64, boss[global.gv08_stage]);
    
    with (oPlayer)
        spriteFree = true;
    
    with (o08_Wall)
        image_index = 1;
    
    if (global.gv08_stage == 4)
    {
        with (o08_BG_A)
            fireWall = true;
        
        with (o08_Wall2)
            instance_destroy();
    }
    
    state = GAMESTATE_BOSS_ACTIVE;
}
else if (state == GAMESTATE_BOSS_POST)
{
    if ((++t % 60) == 0)
    {
        with (o08_Wall)
            image_index = 0;
        
        bonusLevel = 0;
        
        for (var i = 0; i < 4; i++)
        {
            if (perScore[i] == 0 || perScore[i] == 100)
                bonusLevel++;
        }
        
        if (bonusLevel > 0)
        {
            scrBGM(bgm08_bonus);
            scr08_setDisplay(DISPLAY_BONUS_START);
            stagePre = global.gv08_stage;
            
            if (stagePre == 5)
                stagePre = 0;
            
            global.gv08_stage = 5;
            balloonWave = 0;
            balloonCount = 0;
            bPoints = 0;
            tWave = 0;
            
            with (o08_Wall)
                image_index = 2 + num;
            
            state = GAMESTATE_WAVE_PRE;
        }
        else
        {
            _nextStageTrig = true;
        }
    }
}
else if (state == GAMESTATE_ISABELL_INTRO)
{
    if (t++ >= 31)
        t = 0;
    
    if ((t % 4) == 0)
    {
        var nText = global.gv08_stage;
        
        if (global.gv08_stage == 4 && global.gv08_wave > 0)
            nText++;
        
        var strLen = string_length(isaText[nText][lineDialogue]);
        
        if (stepDialogue < strLen)
        {
            stepDialogue++;
            strDialogue[lineDialogue] = string_copy(isaText[nText][lineDialogue], 1, stepDialogue);
        }
        else if (lineDialogue < 3)
        {
            stepDialogue = 0;
            lineDialogue++;
        }
        else
        {
            if (step == 0)
                mute(soundHudIsabellLoop);
            
            step++;
            
            if (step >= 30)
            {
                step = 0;
                lineDialogue = 0;
                stepDialogue = 0;
                
                if (global.gv08_stage == 4 && global.gv08_wave > 0)
                {
                    scr08_setDisplay(DISPLAY_BOSS_HP);
                    state = GAMESTATE_BOSS_ACTIVE;
                    
                    with (o08_Isabell)
                        shoot = true;
                    
                    with (o08_boss05)
                    {
                        nonCollision = false;
                        fireballActive = true;
                        state = 120;
                    }
                }
                else
                {
                    scr08_setDisplay(DISPLAY_WAVE_START);
                    state = GAMESTATE_WAVE_PRE;
                }
            }
        }
    }
}
else if (state == GAMESTATE_DEAD)
{
    if ((++t % 90) == 0)
    {
        global.gv08_lives--;
        scrSaveGame(0);
        
        if (global.gv08_lives >= 0)
        {
            if (radarState == RADAR_OPEN)
                radarState = RADAR_CLOSING;
            
            tranState = 2;
            state = GAMESTATE_TRANSITION;
        }
        else
        {
            state = GAMESTATE_GAME_OVER;
        }
    }
}
else if (state == GAMESTATE_GAME_OVER)
{
    scrGetInput(0);
    
    if (fire2pressed)
        scrExitToTitleScreen();
}
else if (state == GAMESTATE_ENDING_1)
{
    if ((++t % 30) == 0)
    {
        scrBGM(bgm08_end);
        var scoreTot = 0;
        
        for (var i = 0; i < 20; i++)
            scoreTot += global.gv08_score[i];
        
        scoreTot += (global.gv08_lives * 100);
        
        if (scoreTot < CHERRY_GOAL)
            scrWin(global.GOLD_WIN);
        else
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
        instance_create(camera_get_view_x(view_get_camera(0)) + 112, camera_get_view_y(view_get_camera(0)) + 32, o08_EndCutBG);
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o08_EndCutFG);
        state = GAMESTATE_ENDING_2;
    }
}
else if (state == GAMESTATE_ENDING_2)
{
}
else if (state == GAMESTATE_RESULTS)
{
    scrGetInput(0);
    
    if (fire2pressed)
        scrExitToTitleScreen();
}

if (_nextStageTrig)
{
    scr08_setDisplay(DISPLAY_NOISE);
    scrSaveGame(0);
    global.gv08_stage++;
    global.gv08_wave = 0;
    global.gv08_stage_highest = global.gv08_stage;
    tWave = 0;
    scrBGM(stageBGM[global.gv08_stage]);
    runIsabellChat = true;
    
    with (oPlayer)
    {
        spriteFree = false;
        image_index = 1;
    }
    
    with (o08_BG_A)
        state = 11;
    
    state = GAMESTATE_TO_NEXT_STAGE;
}

if (debrisOn)
{
    if (d-- <= 0)
    {
        d = scrIRandomRange(1, debrisRate[global.gv08_stage]);
        
        repeat (2)
        {
            var deb = instance_create(scrIRandomRange(-192, 0), scrIRandomRange(-128, 216), o08_Debris);
            deb.zsp = debrisSpeed[global.gv08_stage];
            deb = instance_create(scrIRandomRange(192, 384), scrIRandomRange(-128, 216), o08_Debris);
            deb.zsp = debrisSpeed[global.gv08_stage];
        }
    }
}
