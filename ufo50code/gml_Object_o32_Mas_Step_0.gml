var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
event_user(USER_PORTRAIT_LOGIC);
scrGetInput(0);

if (state == GAMESTATE_BUFFER)
{
    tBuffer = (tBuffer + 1) % 30;
    
    if (tBuffer != 0)
    {
        exit;
    }
    else
    {
        if (stateBuffered == GAMESTATE_RESET)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        scr32_GamestateSet(stateBuffered);
    }
}
else if (state == GAMESTATE_SETUP)
{
    if (!stateInit)
    {
        stateInit = true;
        blackout = true;
        event_user(USER_PRECOMPUTE_DATA);
        exit;
    }
    
    if (!inRecordOrPlayback() && global.cheatID != 1)
        scr32_GamestateSet(GAMESTATE_INTRO);
    else
        scr32_GamestateSet(GAMESTATE_DAY_START);
    
    subState = 0;
    scrResetSpeedRun();
}
else if (state == GAMESTATE_INTRO)
{
    var _end = false;
    
    if (fire2pressed)
        _end = true;
    
    if (subState == 0 && cutCount == 45)
        scrSfx(soundCutsSnore, 50);
    
    if (subState < 6)
    {
        if (cutCount++ >= tCutIntro[subState])
        {
            cutCount = 0;
            subState++;
            
            if (subState == 2)
            {
                scrSfx(soundCutsAlarmLoop, 50, true);
            }
            else if (subState == 3)
            {
                scrSfx(soundCutsAlarmStop, 50);
            }
            else if (subState == 5)
            {
                scrSfx(soundCutsRemote, 50);
            }
            else if (subState == 6)
            {
                scrSfx(soundCutsTV, 50);
                instance_create(_xv + 72, _yv + 24, o32_TvOn);
            }
        }
    }
    else if (!instance_exists(o32_TvOn))
    {
        _end = true;
    }
    
    if (_end)
    {
        mute(soundCutsSnore);
        mute(soundCutsAlarmLoop);
        mute(soundCutsTV);
        
        with (o32_TvOn)
            instance_destroy();
        
        scrInputClear();
        scr32_GamestateSet(GAMESTATE_NEWS);
    }
}

if (state == GAMESTATE_NEWS)
{
    if (!stateInit)
    {
        scrBGM(bgm32_news);
        dayPreview = 440;
        stateInit = true;
    }
    
    dayPreview--;
    
    if ((dayPreview % 10) == 9)
        anchorFace = (anchorFace + scrIRandomRange(1, 4)) % 6;
    
    if (dayPreview > 0)
    {
        if (fire2pressed)
        {
            if (dayPreview > 300)
                dayPreview = min(dayPreview, 200);
            else if (dayPreview > 10)
                dayPreview = min(dayPreview, 10);
        }
    }
    else
    {
        muteBGM();
        metaTrigger = false;
        scr32_GamestateSet(GAMESTATE_DAY_START, true);
    }
}
else if (state == GAMESTATE_DAY_START)
{
    if (!stateInit)
    {
        scrSfx(soundDayStart, 80);
        event_user(USER_INIT_NEW_DAY);
        stateInit = true;
    }
    
    tTextBlink++;
    
    if (initTrig)
    {
        initTrig = false;
        tTextBlink = 0;
        scr32_GamestateSet(GAMESTATE_PLAY);
    }
}
else if (state == GAMESTATE_PLAY)
{
    if (tPointer > 0)
        tPointer--;
    
    if (!endTrig && global.cheatID != 1)
    {
        generalTimer++;
        event_user(USER_UPDATE_HUD_TIMER);
    }
    
    event_user(USER_TIME_BASED_SPAWNING);
    event_user(USER_DAY_EVENTS);
    
    if (generalTimer == (3600 * dayLength))
    {
        with (player)
        {
            life = 0;
            event_user(2);
        }
    }
    else if (!returnToBase && onionsDelivered[dayNumber] >= onionsDeliveredGoal && global.cheatID != 1)
    {
        if (!endTrig)
        {
            scrBGM(bgm32_overtime);
            returnToBase = true;
            
            with (o32_CPointHome)
                active = 1;
            
            tPointer = 150;
        }
    }
    
    if (endTrig)
    {
        if (tDayEnd == 0)
            muteBGM();
        
        if (tDayEnd++ >= 120)
        {
            endTrig = false;
            
            if (onionsDelivered[dayNumber] > oneDayBest)
                oneDayBest = onionsDelivered[dayNumber];
            
            if (dayNumber < 6)
            {
                dayNumber++;
                
                if (dayNumber == GARDEN_GOAL)
                    scrWin(global.GARDEN_WIN);
                
                dayEvent = ds_list_find_value(eventList, dayNumber % ds_list_size(eventList));
                event_user(USER_CLEANUP);
                scr32_GamestateSet(GAMESTATE_NEWS, true);
            }
            else
            {
                scrSfx(soundWeekEnd, 80);
                
                for (var i = 0; i < 7; i++)
                    onionsTotal += onionsDelivered[i];
                
                scr32_GamestateSet(GAMESTATE_VICTORY);
            }
        }
    }
}

if (state == GAMESTATE_DEATH)
{
    if (fire2pressed)
    {
        scrInputClear();
        
        if (continues > 0)
        {
            continues--;
            event_user(USER_CLEANUP);
            dayEvent = ds_list_find_value(eventList, dayNumber % ds_list_size(eventList));
            scr32_GamestateSet(GAMESTATE_NEWS, true);
        }
        else
        {
            scrSfx(soundResults, 80);
            checkpointActiveName1 = "";
            checkpointActiveName2 = "";
            onionsDelivered[dayNumber] = 0;
            
            for (var i = 0; i < 7; i++)
                onionsTotal += onionsDelivered[i];
            
            scrSaveGame(0);
            scr32_GamestateSet(GAMESTATE_GAME_OVER);
        }
    }
}
else if (state == GAMESTATE_GAME_OVER)
{
    if (fire2pressed)
    {
        scrInputClear();
        scr32_GamestateSet(GAMESTATE_RESET, true);
    }
}
else if (state == GAMESTATE_VICTORY)
{
    dayEvent = EVENT_NOTHING;
    
    if (fire2pressed)
    {
        scrSfx(soundResults, 80);
        scrInputClear();
        scrSaveGame(0);
        
        if (onionsTotal < onionCherryGoal)
            scrWin(global.GOLD_WIN);
        else
            scrWin(global.CHERRY_WIN);
        
        scr32_GamestateSet(GAMESTATE_SUMMARY);
    }
}
else if (state == GAMESTATE_SUMMARY)
{
    if (fire2pressed)
    {
        event_user(USER_CLEANUP);
        scrInputClear();
        scr32_GamestateSet(GAMESTATE_ENDING, false);
        cutCount = 0;
        subState = 0;
    }
}
else if (state == GAMESTATE_ENDING)
{
    var _end = false;
    
    if (fire2pressed)
        _end = true;
    
    if (subState < 7)
    {
        if (cutCount++ >= tCutEnding[subState])
        {
            cutCount = 0;
            subState++;
            
            if (subState == 1)
                scrSfx(soundCutsLook, 50);
            else if (subState == 3)
                scrSfx(soundCutsLook, 50);
            else if (subState == 5)
                scrSfx(soundCutsPonder, 50);
            else if (subState == 7)
                scrBGM(bgm32_gameplay);
        }
    }
    else if (subState == 7)
    {
        if (creditsY > -272)
            creditsY -= 0.1;
        else
            _end = true;
    }
    
    if (_end)
    {
        scrExitToTitleScreen();
        exit;
    }
}

with (o32__enemyPar)
{
    if (autoCleanup)
    {
        if (!beenInView)
        {
            if (!scr32_OnScreen(64, x, y, _xv, _yv))
            {
                instance_destroy();
                exit;
            }
            
            if (scr32_OnScreen(-16, x, y, _xv, _yv))
                beenInView = true;
        }
        else if (!scr32_OnScreen(0, x, y, _xv, _yv))
        {
            instance_destroy();
        }
    }
}

with (o32_eParked)
{
    var _offset = max(0, (y - _yv) div 16);
    depth = 15 - _offset;
}

with (o32__Destructible)
{
    if (offScreenRespawn)
    {
        if (destroyed && !scr32_OnScreen(32, xstart + 8, ystart + 8, _xv, _yv))
            event_user(USER_RESET);
    }
}

with (o32_FxPipe)
{
    if (t-- <= 0)
    {
        t = scrChoose(10, 30, 60);
        
        if (scr32_OnScreen(32, x, y, _xv, _yv))
        {
            var xx = x + 8 + scrIRandomRange(-6, 6);
            var yy = y + 8 + scrIRandomRange(-6, 6);
            var fx = scrFX(s32_FxSmoke, 0.1, xx, yy);
            fx.direction = 60 + scrIRandomRange(-15, 15);
            fx.speed = scrIRandomRange(5, 10) * 0.1;
            fx.flickerMode = true;
            fx.depth = -50;
        }
    }
}

if (godMode)
{
    with (o32_Player)
        life = lifeMax;
    
    generalTimer = 0;
}
