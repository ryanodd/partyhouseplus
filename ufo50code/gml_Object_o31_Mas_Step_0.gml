if (global.cheatID == 1 || startInMinigame)
{
    global.g31_cheat = true;
    room_goto(rm31_ElfSlime);
    exit;
}

if (metaTrigger > 0)
    metaTrigger--;

if (state == STATE_BUFFER)
{
    t = ++t % 30;
    
    if (t == 0)
        scr31_StateSet(stateBuffered);
}

if (state == STATE_INTRO)
{
    if (!initState)
    {
        scrBGM(bgm31_intro);
        initState = true;
    }
    
    var _end = false;
    var _fadeTime = 8;
    
    if (subState == 0)
    {
        t = ++t % _fadeTime;
        
        if (t == 0)
        {
            step++;
            
            if (step == 2)
                subState = 1;
        }
    }
    else if (subState == 1)
    {
        t++;
        
        if (textLine < 3 && (t % 2) == 0)
        {
            textCount++;
            var _stringLength = string_length(cutsText[min((cutsImg * 2) + textLine, 15)]);
            
            if (_stringLength == 0 || textCount >= (_stringLength + 1))
            {
                textCount = 1;
                textLine++;
            }
        }
        
        var _slideTime = 320;
        
        if (cutsImg == 1 || cutsImg == 3 || cutsImg == 5)
            _slideTime -= 150;
        else if (cutsImg == 7)
            _slideTime += 60;
        
        if (t >= _slideTime)
        {
            t = 0;
            textLine = 0;
            textCount = 0;
            step--;
            subState = 2;
        }
    }
    else if (subState == 2)
    {
        t = ++t % _fadeTime;
        
        if (t == 0)
        {
            step--;
            
            if (step == 0)
            {
                cutsImg++;
                
                if (cutsImg < 8)
                    subState = 0;
                else
                    _end = true;
            }
        }
    }
    
    scrGetInput(0);
    
    if (fire2pressed)
        _end = true;
    
    if (_end)
    {
        muteBGM();
        scr31_StateSet(STATE_MAP_SCREEN, true);
        scrResetSpeedRun();
    }
}
else if (state == STATE_MAP_SCREEN)
{
    if (!initState)
    {
        scrBGM(bgm31_map);
        initState = true;
    }
    
    tMapWalk = ++tMapWalk % 15;
    
    if (tMapWalk == 0)
        mapWalk *= -1;
    
    if (mapOffset < 0)
    {
        tMap = ++tMap % 20;
        
        if (tMap == 0)
            mapOffset++;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            muteBGM();
            global.g31_map = 0;
            blackBars = 4;
            scr31_StateSet(STATE_STAGE_START, true);
        }
    }
}
else if (state == STATE_MINIGAME_MENU)
{
    if (!initState)
    {
        scrSfx(soundMinigameMenuText, 80, true);
        initState = true;
    }
    
    if (subState == 0)
    {
        if (!(textLine == 5 && textCount < string_length(mgText[4])))
        {
            if (t++ >= 1)
            {
                t = 0;
                textCount++;
                var _stringLength = string_length(mgText[textLine]);
                
                if (_stringLength == 0 || textCount == (_stringLength + 1))
                {
                    textCount = 1;
                    textLine++;
                }
            }
        }
        else
        {
            mute(soundMinigameMenuText);
            subState = 1;
        }
    }
    else if (subState == 1)
    {
        scrGetInput(0);
        tPointer = ++tPointer % 20;
        
        if (pressLeft || pressRight)
        {
            scrSfx(soundMinigameMenuNavi, 40);
            mgSelect = ++mgSelect % 2;
        }
        
        if (fire2pressed)
        {
            t = 0;
            tPointer = 0;
            
            if (mgSelect == 0)
            {
                scrSfx(soundMinigameMenuYes, 50);
                global.g31_ticket--;
            }
            else
            {
                scrSfx(soundMinigameMenuNo, 50);
            }
            
            subState = 2;
        }
    }
    else if (subState == 2)
    {
        t = ++t % 60;
        
        if (t == 0)
        {
            blackScreen = true;
            subState = 3;
        }
    }
    else if (subState == 3)
    {
        t = ++t % 30;
        
        if (t == 0)
        {
            blackScreen = false;
            
            if (mgSelect == 0)
                room_goto(rm31_ElfSlime);
            else
                room_goto(level[global.g31_level]);
        }
    }
}
else if (state == STATE_STAGE_START)
{
    if (!initState)
    {
        scrBGM(stageBGM[global.g31_level]);
        initState = true;
        var xOffA = 0;
        var xOffB = 0;
        var yOffA = 0;
        var yOffB = 0;
        var introType;
        
        if (global.g31_level == 0)
            introType = 1;
        else if (global.g31_level == 1)
            introType = 0;
        else if (global.g31_level == 2)
            introType = 2;
        else if (global.g31_level == 3)
            introType = 1;
        else if (global.g31_level == 4)
            introType = 0;
        
        if (introType == 1)
            yOffA = 112;
        else if (introType == 2)
            xOffA = -94;
        
        global.g31_life[0] = max(0, global.g31_life[0]);
        global.g31_life[1] = max(0, global.g31_life[1]);
        
        for (var i = 0; i < global.numPlayers; i++)
        {
            if (global.numPlayers == 2)
            {
                if (introType == 2)
                {
                    if (i == 0)
                        yOffB = -16;
                    else
                        yOffB = 16;
                }
                else if (i == 0)
                {
                    xOffB = -24;
                }
                else
                {
                    xOffB = 24;
                }
            }
            
            player[i] = instance_create(x + 8 + xOffA + xOffB, y + 4 + yOffA + yOffB, o31_Player);
            player[i].nPlayer = i;
            
            with (player[i])
            {
                scr31_pSprite(nPlayer);
                tornadoState = global.g31_powerup[i][UnknownEnum.Value_0];
                spreadState = global.g31_powerup[i][UnknownEnum.Value_1];
                
                if (global.g31_powerup[i][UnknownEnum.Value_3] == 1)
                {
                    shieldCount = 1;
                    shield[0] = instance_create(x, y, o31_pShield);
                    shield[0].dad = id;
                    shield[0].sprite_index = sShield;
                }
                else if (global.g31_powerup[i][UnknownEnum.Value_3] == 2)
                {
                    for (var j = 0; j < 5; j++)
                    {
                        shieldCount = 5;
                        shield[j] = instance_create(x, y, o31_pShield);
                        shield[j].dad = id;
                        shield[j].sprite_index = sShield;
                    }
                }
                
                if (global.g31_powerup[i][UnknownEnum.Value_4] > 0)
                {
                    option = instance_create(x, y, o31_Option);
                    
                    if (global.g31_powerup[i][UnknownEnum.Value_4] == 1)
                        option.sprite_index = sOptionA;
                    else
                        option.sprite_index = sOptionB;
                    
                    optionState = global.g31_powerup[i][UnknownEnum.Value_4];
                    
                    for (var j = 0; j <= 20; j++)
                    {
                        xOption[j] = x;
                        yOption[j] = y;
                    }
                }
            }
            
            player[i].control = false;
            
            if (introType == 0)
            {
                player[i].dir = 270;
                player[i].dirAim = 270;
                player[i].sDir = 4;
                player[i].sFace = 1;
            }
            else if (introType == 1)
            {
                player[i].holdUp = true;
            }
            else if (introType == 2)
            {
                player[i].holdRight = true;
            }
            
            update_depth(camera_get_view_y(view_get_camera(0)));
        }
    }
    
    t = ++t % 90;
    
    if (t == 0)
    {
        with (oPlayer)
            control = true;
        
        scr31_StateSet(STATE_GAMEPLAY);
    }
}
else if (state == STATE_STAGE_END)
{
    if (global.g31_level != 3)
    {
        with (oPlayer)
            sprite_index = sVictory;
    }
    
    tLevelEnd++;
    
    if (tLevelEnd == 60)
    {
        if (global.g31_level < 3)
            scrBGM(bgm31_stingWin, false);
    }
    
    if (tLevelEnd >= 300)
    {
        if (global.g31_level < 4)
        {
            global.g31_level++;
            
            if (global.g31_ticket > 0)
                global.g31_map = 2;
            else
                global.g31_map = 1;
            
            room_goto(level[global.g31_level]);
        }
        else
        {
            if (global.g31_deathcount > 0)
            {
                scrWin(global.GOLD_WIN);
                endType = 0;
            }
            else
            {
                scrWin(global.CHERRY_WIN);
                endType = 1;
            }
            
            scrSaveGame(0);
            scr31_StateSet(STATE_ENDING, true);
        }
    }
}
else if (state == STATE_GAMEPLAY)
{
    if (blackBars > 0)
    {
        blackBars -= (1/3);
        blackBars = max(blackBars, 0);
    }
    
    for (var i = 0; i < 2; i++)
    {
        if (tPic[i] > 0)
        {
            tPic[i]--;
            
            if (tPic[i] == 0)
                pic[i] = 0;
        }
    }
    
    if (global.numPlayers == 2 && instance_exists(oPlayer))
    {
        for (var i = 0; i < 2; i++)
        {
            if (global.g31_life[i] >= 0)
                continue;
            
            var ii;
            
            if (i == 0)
                ii = 1;
            else
                ii = 0;
            
            if (global.g31_life[ii] > 0)
            {
                scrGetInput(i);
                
                if (fire2pressed)
                {
                    global.g31_life[i]++;
                    global.g31_life[ii]--;
                    cameraFreeze[i] = true;
                    cameraMode = UnknownEnum.Value_0;
                    var bubble = instance_create(oPlayer.x, oPlayer.y, o31_PlayerBubble);
                    bubble.nPlayer = i;
                    
                    with (bubble)
                        scr31_pSprite(i);
                    
                    player[i] = bubble;
                    playerLife[i] = playerLifeMax[i];
                    pic[i] = 0;
                }
            }
        }
    }
    
    event_user(EVENT_CARD_EXCHANGE);
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    with (o31_eSpawnFront)
    {
        if (modeFrom != -1 && o31_Mas.cameraMode != modeFrom)
            continue;
        
        if (scr31_OnScreen(48, x, y, _xview, _yview))
        {
            var _objSprite = object_get_sprite(spawn);
            xSpawn = x;
            ySpawn = y;
            
            if (_objSprite != -1)
            {
                xSpawn += sprite_get_xoffset(_objSprite);
                ySpawn += sprite_get_yoffset(_objSprite);
            }
            
            var spawned = instance_create(xSpawn, ySpawn, spawn);
            spawned.xx = spawned.x;
            spawned.yy = spawned.y;
            instance_destroy();
        }
    }
    
    with (o31_eSpawnBack)
    {
        if (state == 0)
        {
            if (scr31_OnScreen(0, x, y, _xview, _yview))
                state = 1;
        }
        else if (state == 1)
        {
            if (o31_Mas.cameraMode == UnknownEnum.Value_3 && x < (_xview + 32))
            {
                var xS = (_xview + 48) - sprite_get_width(object_get_sprite(spawn));
                xSpawn = xS - sprite_get_xoffset(object_get_sprite(spawn));
                ySpawn = y - sprite_get_yoffset(object_get_sprite(spawn));
                state = 2;
            }
        }
        else if (state == 2)
        {
            var spawned = instance_create(xSpawn, ySpawn, spawn);
            spawned.xx = spawned.x;
            spawned.yy = spawned.y;
            instance_destroy();
        }
    }
    
    with (o31_eSpawnSide)
    {
        if (state == 0)
        {
            if (x > _xview && x < (_xview + 384) && y > _yview && y < (_yview + 216))
                state = 1;
        }
        else if (state == 1)
        {
            var _cameraMode = -1;
            
            with (o31_Mas)
                _cameraMode = cameraMode;
            
            if (_cameraMode == UnknownEnum.Value_1)
            {
                if (y > (_yview + 32 + offset))
                {
                    var xS;
                    
                    if (x < (_xview + 192))
                        xS = (_xview + 48) - sprite_get_width(object_get_sprite(spawn));
                    else
                        xS = ((_xview + 384) - 48) + sprite_get_width(object_get_sprite(spawn));
                    
                    xSpawn = xS - sprite_get_xoffset(object_get_sprite(spawn));
                    ySpawn = y - sprite_get_yoffset(object_get_sprite(spawn));
                    state = 2;
                    exit;
                }
            }
            
            if (_cameraMode == UnknownEnum.Value_2)
            {
                if (x > (_xview + 128 + offset))
                {
                    var yS;
                    
                    if (y < (_yview + 108))
                        yS = _yview - sprite_get_height(object_get_sprite(spawn));
                    else
                        yS = _yview + 216;
                    
                    xSpawn = x + sprite_get_xoffset(object_get_sprite(spawn));
                    ySpawn = yS + sprite_get_yoffset(object_get_sprite(spawn));
                    state = 2;
                    exit;
                }
            }
            
            if (_cameraMode == UnknownEnum.Value_3)
            {
                if (x < (_xview + 256 + offset))
                {
                    var yS;
                    
                    if (y < (_yview + 108))
                        yS = _yview - sprite_get_height(object_get_sprite(spawn));
                    else
                        yS = _yview + 216;
                    
                    xSpawn = x + sprite_get_xoffset(object_get_sprite(spawn));
                    ySpawn = yS + sprite_get_yoffset(object_get_sprite(spawn));
                    state = 2;
                    exit;
                }
            }
        }
        else if (state == 2)
        {
            var spawned = instance_create(xSpawn, ySpawn, spawn);
            spawned.xx = spawned.x;
            spawned.yy = spawned.y;
            instance_destroy();
        }
    }
    
    if (cameraMode == UnknownEnum.Value_0)
    {
        with (oEnemy)
        {
            if (!runIn && !scr31_OnScreen(16, x, y, _xview, _yview))
                instance_destroy();
        }
    }
    else if (cameraMode == UnknownEnum.Value_1)
    {
        with (oEnemy)
        {
            if (!runIn && y > (_yview + 216 + 16))
                instance_destroy();
        }
    }
    else if (cameraMode == UnknownEnum.Value_2)
    {
        with (oEnemy)
        {
            if (!runIn && x > (((_xview + 384) - 32) + 16))
                instance_destroy();
        }
    }
    else if (cameraMode == UnknownEnum.Value_3)
    {
        with (oEnemy)
        {
            if (!runIn && x < ((_xview + 32) - 16))
                instance_destroy();
        }
    }
    
    with (o31__eBulletPar)
    {
        if (destroyOffScreen)
        {
            if (!scr31_OnScreen(32, x, y, _xview, _yview))
                instance_destroy();
        }
    }
    
    if (tTicket > 0)
        tTicket--;
    
    tBlink = ++tBlink % 20;
    
    if (tBlink == 0)
    {
        for (var i = 0; i < 2; i++)
        {
            var _middleCard = cardSlot[i][1];
            
            if (_middleCard != UnknownEnum.Value_5 && _middleCard == cardSlot[i][0])
            {
                with (o31_Card)
                {
                    if (type == _middleCard)
                        tBlink = 5;
                }
            }
        }
    }
}
else if (state == STATE_GAME_OVER)
{
    if (subState == 0)
    {
        t = ++t % 90;
        
        if (t == 0)
            subState = 1;
    }
    else if (subState == 1)
    {
        t = ++t % 180;
        
        if (t == 0)
        {
            muteBGM();
            
            with (o31__ePar)
                instance_destroy();
            
            with (o31__eBulletPar)
                instance_destroy();
            
            with (oPlayer)
                instance_destroy();
            
            global.g31_deathcount++;
            global.g31_deathcount = min(global.g31_deathcount, 99);
            global.g31_life[0] = 3;
            global.g31_life[1] = 3;
            global.g31_ticket = 0;
            scrSaveGame(0);
            blackScreen = true;
            subState = 2;
        }
    }
    else if (subState == 2)
    {
        t = ++t % 30;
        
        if (t == 0)
            room_restart();
    }
}
else if (state == STATE_ENDING)
{
    if (!initState)
    {
        scrBGM(bgm31_intro);
        initState = true;
    }
    
    if (subState == 0)
    {
        t++;
        
        if (textLine < array_length(endText[endType]) && (t % 2) == 0)
        {
            textCount++;
            var _stringLength = string_length(endText[endType][textLine]);
            
            if (_stringLength == 0 || textCount >= (_stringLength + 1))
            {
                textCount = 1;
                textLine++;
                
                if (textLine == array_length(endText[endType]))
                {
                    t = 0;
                    subState = 1;
                }
            }
        }
    }
    else if (subState == 1)
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            subState = 2;
            var _xview = 384;
            set_xview(_xview);
            
            with (oPlayer)
                instance_destroy();
        }
    }
    else if (subState == 2)
    {
        t = ++t % 30;
        
        if (t == 0)
        {
            subState = 3;
            miscCount = 30;
        }
    }
    else if (subState == 3)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
            
            with (obj)
            {
                depth = -501;
                style = 3;
                fontType = 1;
                fontHeight = 16;
                scrollLines = 35;
                scrollMax = 35;
                xShift = -64;
                textLingerTime = 180;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_31_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            subState = 4;
        }
    }
    else if (subState == 4)
    {
        if (!instance_exists(oDCut))
        {
            instance_create(camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_y(view_get_camera(0)) + 108, o31_TheEnd);
            subState = 5;
            miscCount = 60;
        }
    }
    else if (subState == 5)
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

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5
}
