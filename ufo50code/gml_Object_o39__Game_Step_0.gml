if (shakeCount > 0)
{
    shakeCount -= 1;
    
    if (shakeCount == 0)
        set_view(viewOrigX, viewOrigY);
    else
        set_view(viewOrigX + randSpace(2), viewOrigY + randSpace(2));
}

if (state == STATE_DEAD)
{
    if (killerCount == 0)
    {
        muteBGM();
        scrSfx(o39__Game.soundBloodSplats, 50);
        bgmCurr = -4;
        bgmState = 1;
    }
    
    obj = instance_create(camera_get_view_x(view_get_camera(0)) + rand(64, 320), camera_get_view_y(view_get_camera(0)) + rand(64, 120), o39_BloodSplat);
    obj = instance_create(camera_get_view_x(view_get_camera(0)) + rand(64, 320), camera_get_view_y(view_get_camera(0)) + rand(64, 120), o39_BloodSplat);
    obj.type = rand(1, 2);
    killerCount += 1;
    killerTime = 8;
    killerRoom = -1;
    
    if (killerCount == 6)
    {
        state = 1;
        substate = 5;
        
        if (global.language == global.LANG_JAPANESE)
        {
            str1 = "";
            str2 = "                    " + scrString("shriek");
            str3 = "";
        }
        else
        {
            str1 = "";
            str2 = "                 " + scrString("shriek");
            str3 = "";
        }
    }
    
    with (o39__Cursor)
    {
        xVel = 0;
        yVel = 0;
    }
}

if (state == STATE_INTRO)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        scrExitToTitleScreen();
        exit;
    }
    
    if (substate == 0)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrStringExt("intro_1", 0, 0, 0));
            
            with (oTextBox)
            {
                soundText = other.soundText;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 1)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrStringExt("intro_2", 0, 0, 0));
            
            with (oTextBox)
            {
                soundText = other.soundText;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrStringExt("intro_3", 0, 0, 0));
            
            with (oTextBox)
            {
                soundText = other.soundText;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            miscCount = 120;
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            with (o39_IntroRoad)
                crash = true;
        }
    }
}
else if (state == STATE_WARNING)
{
    scrGetInput(0);
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (fire2pressed)
    {
        scr39_GotoRoom(ROOM_STARTING, 2);
        scrResetSpeedRun();
        exit;
    }
}

if (!verify(oGame))
    exit;

if (state == STATE_FADEIN_TRANSITION)
{
    if (oGame.fadeIn && tensionState == 1)
    {
        state = STATE_NORMAL;
        tensionState = 0;
        
        with (o39_tensionBG)
            instance_destroy();
        
        with (o39_tensionFG)
            instance_destroy();
        
        with (o39_tensionKiller)
            instance_destroy();
    }
    else if (oGame.fadeIn && nextRoom == ROOM_JOURNAL)
    {
        var _n = nextRoom;
        row = floor(nextRoom / 6);
        col = nextRoom % 6;
        nextRoom = _n;
        set_view(384 * col, 224 * row);
        
        with (o39__Cursor)
        {
            prevX = x;
            prevY = y;
            x = camera_get_view_x(view_get_camera(0)) + 192;
            y = camera_get_view_y(view_get_camera(0)) + 108;
            xVel = 0;
            yVel = 0;
        }
        
        currRoom = nextRoom;
        state = STATE_NORMAL;
    }
    else if (oGame.fadeIn && nextRoom == ROOM_STATS)
    {
        var _n = nextRoom;
        row = floor(nextRoom / 6);
        col = nextRoom % 6;
        nextRoom = _n;
        set_view(384 * col, 224 * row);
        currRoom = nextRoom;
        state = STATE_ENDING_STATS;
        miscCount = 120;
        
        with (o39__Cursor)
            instance_destroy();
    }
    else if (oGame.fadeIn)
    {
        if (bgmState == 1)
        {
            if (firstRoomStinger)
            {
                scrBGM(bgm39_stingStart, false);
                firstRoomStinger = false;
            }
            else if (bgmCurr != bgmScene[nextRoom])
            {
                bgmCurr = bgmScene[nextRoom];
                
                if (bgmCurr != -4)
                    scrBGM(bgmCurr);
            }
        }
        
        with (o39_tensionBG)
            instance_destroy();
        
        with (o39_tensionFG)
            instance_destroy();
        
        with (o39_tensionKiller)
            instance_destroy();
        
        with (o39_tensionHand)
            instance_destroy();
        
        switch (nextRoom)
        {
            case 0:
            case 1:
            case 9:
            case 10:
            case 11:
            case 22:
            case 23:
                dir = 0;
                break;
            
            case 2:
            case 3:
            case 8:
            case 26:
            case 27:
            case 28:
                dir = 1;
                break;
            
            case 6:
            case 7:
            case 12:
            case 13:
            case 16:
            case 17:
            case 19:
            case 20:
            case 21:
            case 24:
            case 25:
            case 29:
                dir = 2;
                break;
            
            case 4:
            case 5:
            case 14:
            case 15:
            case 18:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34:
                dir = 3;
                break;
        }
        
        var _n = nextRoom;
        row = floor(nextRoom / 6);
        col = nextRoom % 6;
        nextRoom = _n;
        
        if (instance_exists(o39_aKiller) && killerRoom != currRoom && killerRoom != nextRoom)
        {
            killerRoom = currRoom;
            
            with (o39_aKiller)
            {
                x = camera_get_view_x(view_get_camera(0)) + 128;
                y = camera_get_view_y(view_get_camera(0)) + 96 + 7;
            }
        }
        
        set_view(384 * col, 224 * row);
        currRoom = nextRoom;
        state = STATE_TEXT;
        
        if (instance_exists(o39_aKiller) && currRoom != killerRoom)
        {
            var startTensionGame = false;
            
            if (currRoom == ROOM_LIVING_ROOM && instance_exists(o39_aCurtains))
            {
                scr39_SplitString(scrString("hide_curtains"));
                startTensionGame = true;
            }
            else if (currRoom == ROOM_BEDROOM && instance_exists(o39_aBedPlant))
            {
                scr39_SplitString(scrString("hide_houseplant"));
                startTensionGame = true;
            }
            else if (currRoom == ROOM_GARDEN)
            {
                scr39_SplitString(scrString("hide_bush"));
                startTensionGame = true;
            }
            else if (currRoom == ROOM_PLAYROOM && instance_exists(o39_aToyBear))
            {
                scr39_SplitString(scrString("hide_bear"));
                startTensionGame = true;
            }
            else if (currRoom == ROOM_LOUNGE && instance_exists(o39_aLoungePlant))
            {
                scr39_SplitString(scrString("hide_houseplant"));
                startTensionGame = true;
            }
            else if (currRoom == ROOM_ATTIC)
            {
                scr39_SplitString(scrString("hide_mannequins"));
                startTensionGame = true;
            }
            else if (!scr39_RoomZoom(currRoom) && currRoom != lastRoom)
            {
                if (killerTime < 8)
                    killerTime = 10;
                else
                    killerTime += 3;
            }
            
            if (startTensionGame)
            {
                muteBGM();
                bgmState = 10;
                scrSfx(soundKillerApproach, 70);
                state = STATE_TENSION_TRANSITION;
                exit;
            }
            
            if (killerTime >= 20)
            {
                scrBGM(bgm39_stingWin, false);
                
                if (bgmState == 20)
                    bgmState = 1;
                
                bgmCurr = -4;
                event_user(0);
                scr39_SplitString(scrString("regain_composure"));
                
                with (o39__Cursor)
                {
                    x = camera_get_view_x(view_get_camera(0)) + 192;
                    y = camera_get_view_y(view_get_camera(0)) + 108;
                    xVel = 0;
                    yVel = 0;
                }
                
                exit;
            }
        }
        
        if (verify(o39_aKiller) && currRoom == killerRoom)
        {
            killerTime = 1;
            scr39_SplitString(scrString("back_into_killer"));
            
            with (o39__Cursor)
            {
                x = o39_aKiller.x;
                y = o39_aKiller.y - 24;
                xVel = 0;
                yVel = 0;
            }
            
            exit;
        }
        else if (currRoom == ROOM_STARTING && killerCount == -99)
        {
            if (killerHit < 3)
                killerGuard = false;
            
            killerMeet = 3;
            killerTime = killerTimeMax;
            killerCount = killerCountMax;
            bgmState = 1;
            bgmCurr = -4;
            
            with (o39_aKiller)
                instance_destroy();
            
            with (o39_BloodSplat)
                instance_destroy();
            
            scr39_SplitString(scrString("wake_up"));
        }
        else if (currRoom == ROOM_MAZE && lastRoom == ROOM_MAZE)
        {
            scr39_SplitString(scrString("back_to_entrance"));
            o39__Game.killerMeet = 3;
            o39__Game.killerCount = 30;
            
            if (o39__Game.killerTime > 12)
                o39__Game.killerTime = 12;
        }
        else if (currRoom == ROOM_ENDING1)
        {
            scrBGM(bgm39_title);
            scr39_SplitString(scrString("you_escaped"));
            state = 1;
            substate = 99;
            scrWin(global.GOLD_WIN);
            endingType = 1;
        }
        else if (currRoom == ROOM_ENDING2)
        {
            scrBGM(bgm39_title);
            scr39_SplitString(scrString("nightmare_is_over"));
            state = 1;
            substate = 99;
            scrWin(global.CHERRY_WIN);
            
            if (deaths > 0)
                endingType = 2;
            else
                endingType = 3;
        }
        else if (scr39_RoomZoom(lastRoom) || scr39_RoomHasVisited(currRoom))
        {
            state = STATE_NORMAL;
        }
        else if (currRoom == ROOM_STARTING)
        {
            scr39_SplitString(scrString("where_am_i"));
            substate = -1;
        }
        else if (currRoom == ROOM_BATHROOM_TUB && o39_aHand.open == 1)
        {
            scr39_SplitString(scrString("room_bathroom_tub"));
        }
        else if (currRoom == ROOM_KITCHEN && killerMeet == 0)
        {
            scr39_SplitString(scrString("step_into_kitchen"));
        }
        else
        {
            if (currRoom == ROOM_SHED)
            {
                if (shedInsanity == 0)
                {
                    shedInsanity = 1;
                    insanity += 1;
                }
            }
            else if (currRoom == ROOM_DOG)
            {
                if (dogInsanity == 0)
                {
                    dogInsanity = 1;
                    insanity += 1;
                }
            }
            else if (currRoom == ROOM_FINAL)
            {
                insanity = 10;
            }
            
            roomHasVisited[currRoom] = 1;
            scrSaveGame(0);
            scr39_SplitString(roomDesc[currRoom]);
        }
        
        if (lastRoom < ROOM_JOURNAL)
        {
            with (o39__Cursor)
            {
                x = camera_get_view_x(view_get_camera(0)) + 192;
                y = camera_get_view_y(view_get_camera(0)) + 108;
            }
        }
        else
        {
            with (o39__Cursor)
            {
                x = prevX;
                y = prevY;
            }
        }
        
        roomHasVisited[currRoom] = 1;
    }
}

if (state == STATE_ENDING_STATS)
{
    if (endingType == 2)
    {
        if (o39__Game.killerAlt == 1)
        {
            with (o39_IntroRoad)
                sprite_index = s39_IntroEndHamfected;
        }
        else
        {
            with (o39_IntroRoad)
                sprite_index = s39_IntroEndInfected;
        }
    }
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        if (endingType != 3)
        {
            if (deaths == 1)
                scrDrawTextBoxOpenedSplit(scrStringVal("bad_dream", deaths));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("bad_dreams", deaths));
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("clean_escape"));
        }
        
        with (oTextBox)
        {
            drawBorder = false;
            alignCenter = true;
            autoClose = true;
        }
        
        state = STATE_ENDING_STATS_TO_CREDITS;
        substate = 0;
    }
}
else if (state == STATE_ENDING_STATS_TO_CREDITS)
{
    if (!instance_exists(oTextBox))
    {
        state = STATE_ENDING_CREDITS;
        substate = 0;
    }
}
else if (state == STATE_ENDING_CREDITS)
{
    if (substate == 0)
    {
        obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 2;
            scrollX = 216;
            scrollLines = 52;
            scrollMax = scrollLines;
            blackBG = true;
            skippable = true;
            fontType = 1;
            
            for (var n = 0; n < scrollLines; n++)
                strScroll[n] = scrStringManual("game_credits_39_" + string(n + 1), 0);
        }
        
        substate += 1;
    }
    else if (substate == 1)
    {
        if (!instance_exists(oDCut))
        {
            substate += 1;
            stateTimer = 60;
        }
    }
    else if (substate == 2)
    {
        if (stateTimer > 0)
        {
            stateTimer -= 1;
        }
        else
        {
            with (o39_IntroRoad)
                scare = true;
            
            substate += 1;
            stateTimer = 30;
        }
    }
    else if (stateTimer > 0)
    {
        stateTimer -= 1;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
            scrExitToTitleScreen();
    }
}

if (state == STATE_NORMAL)
{
    if (killerMeet > 0)
    {
        if (killerTime == -1 || !killerActive || scr39_RoomZoom(currRoom))
        {
        }
        else if (killerCount > 0)
        {
            killerCount -= 1;
        }
        else
        {
            if (killerTime > 0)
            {
                killerTime -= 1;
                
                if (killerTime == 8)
                {
                    scrBGM(bgm39_action);
                    bgmState = 20;
                    
                    with (o39_aKiller)
                        instance_destroy();
                    
                    instance_create(camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_y(view_get_camera(0)) + 96 + 7, o39_aKiller);
                    state = STATE_TEXT;
                    substate = 0;
                    miscCount = 60;
                    shakeCount = 40;
                    viewOrigX = camera_get_view_x(view_get_camera(0));
                    viewOrigY = camera_get_view_y(view_get_camera(0));
                    killerRoom = currRoom;
                    
                    if (currRoom == ROOM_CHILDRENS || currRoom == ROOM_HALLWAY_UPPER || currRoom == ROOM_PLAYROOM || currRoom == ROOM_BATHROOM_UPPER || currRoom == ROOM_LOUNGE)
                    {
                        with (o39__Cursor)
                        {
                            x = o39_aKiller.x;
                            y = o39_aKiller.y - 24;
                            xVel = 0;
                            yVel = 0;
                        }
                    }
                    
                    if (killerMeet == 1)
                    {
                        scr39_SplitString(scrString("killer_meet"));
                        
                        with (o39_aKillerSmall)
                            instance_destroy();
                        
                        killerMeet = 2;
                    }
                    else
                    {
                        scr39_SplitString(scrString("killer_appear"));
                    }
                }
                else if (killerTime < 1)
                {
                    state = STATE_DEAD;
                    shakeCount = 20;
                    viewOrigX = camera_get_view_x(view_get_camera(0));
                    viewOrigY = camera_get_view_y(view_get_camera(0));
                    
                    if (o39__Game.deaths < 99)
                        o39__Game.deaths += 1;
                    
                    scrSaveGame(0);
                    exit;
                }
            }
            
            killerCount = killerCountMax;
        }
    }
}

if (!verify(oGame))
    exit;

if (state == STATE_TEXT || state == STATE_TEXT_USE_ITEM || state == STATE_TENSION_TRANSITION || state == STATE_TEXT_YESNO || state == STATE_AUDIO_STINGER_WAIT)
{
    if (oGame.fadeIn)
        exit;
    
    if (miscCount > 0)
    {
        miscCount -= 1;
        exit;
    }
    
    scrGetInput(0);
    
    if (fire2pressed && !oGame.fadeIn && !instance_exists(o39_aKillerDie) && tStinger == -1)
    {
        if (currStr < 4)
        {
            currStr = 4;
        }
        else
        {
            currStr = 1;
            strCount = 1;
            nextCharCount = 0;
            nextCharCountMax = 10;
            str1 = "";
            str2 = "";
            str3 = "";
            
            with (o39__Cursor)
                canCheck = false;
            
            if (substate != 0)
            {
                if (substate == -1)
                {
                    state = STATE_TEXT;
                    substate = 0;
                    scr39_SplitString(scrStringExt("more_starting", 0, 0, 0));
                }
                else if (substate == 1)
                {
                    scrSfx(o39__Game.soundClockBreakB, 50);
                    state = STATE_TEXT;
                    substate = 0;
                    scr39_SplitString(scrStringExt("more_clock", 0, 0, 0));
                    scr39_AlertKiller();
                    scr39_RemoveObject("THE BRASS KEY");
                    instance_create(222, 358, o39_aCog);
                    o39__Game.event_cog = 1;
                }
                else if (substate == 2)
                {
                    if (o39_aDoorGarage.open == ITEM_CLOSED)
                    {
                        state = STATE_TEXT;
                        substate = 0;
                        scr39_SplitString(scrString("more_garage"));
                    }
                    else
                    {
                        state = STATE_TEXT_YESNO;
                        substate = 0;
                        scr39_SplitString(scrString("more_escape"));
                    }
                }
                else if (substate == 3)
                {
                    scrSfx(o39__Game.soundItemTake, 50);
                    state = STATE_TEXT;
                    substate = 0;
                    scr39_SplitString(scrString("more_incapacitate"));
                    scr39_RemoveObject("THE ARMED CROSSBOW");
                    scr39_TakeObject("THE IRON KEY");
                }
                else if (substate == 4)
                {
                    nextRoom = ROOM_ENDING2;
                    
                    if (!oGame.fadeOut)
                    {
                        oGame.fadeOut = true;
                        state = 99;
                    }
                }
                else if (substate == 5)
                {
                    state = STATE_TEXT;
                    substate = 0;
                    killerCount = -99;
                    scr39_SplitString(scrString("more_death"));
                }
                else if (substate == 99)
                {
                    state = STATE_TEXT;
                    substate = 0;
                    
                    if (global.language == global.LANG_JAPANESE)
                    {
                        str1 = "";
                        str2 = "             " + scrString("theend");
                        str3 = "";
                    }
                    else
                    {
                        str1 = "";
                        str2 = "                   " + scrString("theend");
                        str3 = "";
                    }
                }
            }
            else if (state == STATE_TEXT_USE_ITEM)
            {
                state = STATE_TEXT_USE_ITEM_ON;
            }
            else if (state == STATE_TENSION_TRANSITION)
            {
                if (tensionState == 0)
                {
                    state = STATE_TENSION_GAME;
                    miscCount = 120;
                    
                    if (!oGame.fadeOut)
                        oGame.fadeOut = true;
                    
                    exit;
                }
                else if (tensionState == 1)
                {
                    o39__Game.nextRoom = o39__Game.currRoom;
                    
                    if (!oGame.fadeOut)
                    {
                        oGame.fadeOut = true;
                        o39__Game.state = 99;
                    }
                    
                    tensionState = 0;
                    event_user(0);
                    
                    with (o39__Cursor)
                    {
                        xVel = 0;
                        yVel = 0;
                    }
                }
                else if (tensionState == 2)
                {
                    killerCount = 0;
                    tensionState = 0;
                    state = STATE_DEAD;
                    shakeCount = 20;
                    viewOrigX = camera_get_view_x(view_get_camera(0));
                    viewOrigY = camera_get_view_y(view_get_camera(0));
                    
                    with (o39__Cursor)
                    {
                        xVel = 0;
                        yVel = 0;
                    }
                    
                    exit;
                }
            }
            else if (state == STATE_TEXT_YESNO)
            {
                state = STATE_TEXT_YESNO_SELECT;
                
                if (global.language == global.LANG_JAPANESE)
                {
                    str1 = "";
                    str2 = "        はい          いいえ";
                    str3 = "";
                }
                else
                {
                    str1 = "";
                    str2 = "            " + scrString("yesno");
                    str3 = "";
                }
            }
            else if (currRoom == ROOM_ENDING1 || currRoom == ROOM_ENDING2)
            {
                nextRoom = ROOM_STATS;
                miscCount = 60;
                
                if (!oGame.fadeOut)
                {
                    oGame.fadeOut = true;
                    state = 99;
                }
            }
            else if (killerCount == -99)
            {
                scrSfx(o39__Game.soundTransitionDeath, 30);
                
                if (currRoom == ROOM_STARTING)
                {
                    with (o39_aKiller)
                        instance_destroy();
                    
                    with (o39_BloodSplat)
                        instance_destroy();
                }
                
                nextRoom = ROOM_STARTING;
                
                if (!oGame.fadeOut)
                {
                    oGame.fadeOut = true;
                    state = 99;
                }
            }
            else
            {
                state = STATE_NORMAL;
            }
        }
    }
    else if (nextCharCount > 0)
    {
        nextCharCount -= 1;
    }
    else
    {
        strCount += 1;
        strTemp = "";
        
        if (currStr == 1)
            strTemp = str1;
        else if (currStr == 2)
            strTemp = str2;
        else if (currStr == 3)
            strTemp = str3;
        
        if (strCount > string_length(strTemp))
        {
            strCount = 1;
            currStr += 1;
        }
        
        if (fire1)
            nextCharCount = 1;
        else
            nextCharCount = 2;
    }
}
else if (state == STATE_TEXT_YESNO_SELECT)
{
    scrGetInput(0);
    var pSel = sel;
    
    if (pressRight)
        sel = 1;
    else if (pressLeft)
        sel = 0;
    
    if (pSel != sel)
        scrSfx(soundOptionNavi, 10);
    
    if (fire2pressed)
    {
        if (sel == 0)
        {
            muteBGM();
            scrSfx(soundOptionYES, 50);
            nextRoom = 36;
            
            if (!oGame.fadeOut)
            {
                oGame.fadeOut = true;
                state = 99;
            }
        }
        else
        {
            scrSfx(soundOptionNO, 15);
            scr39_AlertKiller();
            state = 0;
        }
        
        str1 = "";
        str2 = "";
        str3 = "";
        sel = 0;
    }
}

if (!verify(oGame))
    exit;

if (state == STATE_TENSION_GAME)
{
    if (oGame.fadeIn)
    {
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o39_tensionBG);
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o39_tensionFG);
        instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 128, camera_get_view_y(view_get_camera(0)) + 80, o39_tensionKiller);
        state = STATE_TENSION_GAME2;
    }
}
else if (state == STATE_TENSION_GAME2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrBGM(bgm39_hide);
        bgmState = 11;
        instance_create(camera_get_view_x(view_get_camera(0)) + 40, camera_get_view_y(view_get_camera(0)) + 180, o39_tensionBar);
        instance_create(camera_get_view_x(view_get_camera(0)) + 192 + rand(48, 96), camera_get_view_y(view_get_camera(0)) + 180, o39_tensionGoal);
        instance_create(camera_get_view_x(view_get_camera(0)) + 40, camera_get_view_y(view_get_camera(0)) + 180, o39_tensionMark);
        state = STATE_TENSION_GAME3;
    }
}

if (state == STATE_AUDIO_STINGER_WAIT)
{
    if (tStinger-- <= 0)
    {
        bgmCurr = -4;
        scr39_AlertKiller();
        tStinger = -1;
    }
}
