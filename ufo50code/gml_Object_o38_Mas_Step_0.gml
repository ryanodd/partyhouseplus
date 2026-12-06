if (lvInit)
{
    event_user(EVENT_LEVEL_GENERATION);
    gameMode = MODE_OVERWORLD;
    starCount = 0;
    lvInit = false;
}

if (state == 0)
{
    if (starCount == 6)
        global.solutionState = true;
    else
        global.solutionState = false;
    
    if (stateBGM == 0)
    {
        if (gameMode == MODE_OVERWORLD)
        {
            var _currArea = floor(global.g38_level * 0.5);
            
            if (tEnd < 0)
            {
                var _bgm = overworldBGM[_currArea];
                
                if (_bgm != -4)
                    scrBGM(_bgm);
            }
            else if (_currArea < 7)
            {
                scrBGM(bgm38_timer);
            }
            else
            {
                scrBGM(bgm38_timerAlternate);
            }
        }
        else if (gameMode == MODE_CAVE)
        {
            var _bgm = caveBGM[currCave];
            
            if (_bgm != -1)
                scrBGM(_bgm);
        }
        
        stateBGM = 1;
    }
    
    if (tTrans > 0)
        tTrans--;
    
    if (screenshake > 0)
        screenshake--;
    
    if (tLifeBlink++ >= 40)
        tLifeBlink = 0;
    
    if (tResourceBuffer > 0)
    {
        tResourceBuffer--;
    }
    else
    {
        if (coinBuffer > 0)
        {
            var _valueShift = coinBuffer * 0.5;
            coinBuffer = floor(_valueShift);
            coinDisplay += ceil(_valueShift);
            coinDisplay = clamp(coinDisplay, 0, 9999);
            
            if (coinBuffer == 0)
                coinDisplay = global.g38_coin;
            
            tResourceBuffer = 3;
        }
        
        if (fuelBuffer > 0)
        {
            var _valueShift = fuelBuffer * 0.5;
            fuelBuffer = floor(_valueShift);
            fuelDisplay += ceil(_valueShift);
            fuelDisplay = clamp(fuelDisplay, 0, global.g38_fuelMax);
            
            if (fuelBuffer == 0)
                fuelDisplay = global.g38_fuel;
            
            tResourceBuffer = 3;
        }
    }
    
    if (!eBActivated && instance_exists(o38_Ibell))
    {
        if (o38_Ibell.x > 112)
        {
            scr38_InstanceControl(3);
            eBActivated = true;
        }
    }
    
    if (tEnd != -1 && screenshake == 0)
    {
        if (stateBGM == 2 && tDeath == 0)
            stateBGM = 0;
        
        if (tEndFreeze > 0)
        {
            tEndFreeze--;
        }
        else if (tEnd-- == 0)
        {
            if (ghoulSpawn == -1)
            {
                muteBGM();
                stateBGM = 2;
                scrSfx(soundVoidState, 95);
                
                with (o38_TimeRing)
                    instance_destroy();
                
                if (!instance_exists(o38_Veil))
                {
                    var veil = instance_create(x, y, o38_Veil);
                    veil.yCamMax = (overworldHeight * 16) - 224;
                }
                
                ghoulSpawn++;
            }
        }
    }
    
    if (ghoulSpawn != -1)
    {
        if (ghoulSpawn < 240)
        {
            if ((ghoulSpawn % 30) == 0)
            {
                var _x = camera_get_view_x(view_get_camera(0));
                var _y = camera_get_view_y(view_get_camera(0));
                
                switch (ghoulSpawnDir)
                {
                    case 0:
                        _x += 400;
                        _y += scrIRandomRange(32, 184);
                        break;
                    
                    case 90:
                        _x += scrIRandomRange(32, 352);
                        _y -= 16;
                        break;
                    
                    case 180:
                        _x -= 16;
                        _y += scrIRandomRange(32, 184);
                        break;
                    
                    case 270:
                        _x += scrIRandomRange(32, 352);
                        _y += 248;
                        break;
                }
                
                var ghoul = instance_create(_x, _y, o38_eEggerB);
                ghoul.dir = scrWrap(ghoulSpawnDir + 180, 360);
                ghoulSpawnDir = scrWrap(ghoulSpawnDir - 90, 360);
            }
            
            ghoulSpawn++;
        }
    }
    
    if (tLvName > 0)
    {
        tLvName--;
        
        if (tLvName <= 210 && (tLvName % 3) == 0 && lvStringSiz < string_length(lvName[global.g38_level]))
        {
            scrSfx(soundLevelText, 60);
            lvStringSiz++;
        }
    }
}

if (state == 10)
{
    if (stateBGM == 0)
    {
        if (global.g38_level < 104)
            scrBGM(bgm38_map);
        else
            scrBGM(bgm38_mapAlternate);
        
        stateBGM = 1;
    }
    
    scrGetInput(0);
    
    if (mapPDraw < 40)
    {
        mapPDraw++;
    }
    else
    {
        mapPDraw = 0;
        mapArrow *= -1;
    }
    
    if (tMapImg++ >= 20)
    {
        tMapImg = 0;
        
        for (var i = 0; i < 4; i++)
        {
            if (scrIRandomRange(0, 5) == 0)
            {
                if (mapImg[i] == 0 || mapImg[i] == 2)
                    mapImg[i] = 1;
                else
                    mapImg[i] = scrChoose(0, 2);
            }
        }
        
        if (mapImg[4] == 0)
        {
            if (scrIRandomRange(0, 7) == 0)
                mapImg[4] = 1;
        }
        else
        {
            mapImg[4] = 0;
        }
        
        if (mapImg[5] < 3)
            mapImg[5]++;
        else
            mapImg[5] = 0;
    }
    
    if (global.g38_level == 101 || global.g38_level == 102 || global.g38_level == 103)
    {
        if (pressLeft || pressRight)
        {
            scrSfx(soundMapNavi, 50);
            mapPDraw = 0;
            
            if (mapSel == 0)
            {
                mapSel = 1;
                mapArrow = 1;
            }
            else
            {
                mapSel = 0;
                mapArrow = -1;
            }
        }
    }
    
    if (fire2pressed)
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundMapSelect, 50);
        mapPDraw = 0;
        state = 11;
    }
}
else if (state == 11)
{
    mapPDraw = (mapPDraw + 1) % 6;
    
    if (t++ == 32)
    {
        t = 0;
        
        if (global.g38_level == 100)
        {
            global.g38_level = 0;
        }
        else if (global.g38_level == 101)
        {
            if (mapSel == 0)
            {
                global.g38_level = 2;
                global.g38_path[0] = 0;
            }
            else
            {
                global.g38_level = 4;
                global.g38_path[0] = 1;
            }
        }
        else if (global.g38_level == 102)
        {
            if (mapSel == 0)
            {
                global.g38_level = 6;
                global.g38_path[1] = 0;
            }
            else
            {
                global.g38_level = 8;
                global.g38_path[1] = 1;
            }
        }
        else if (global.g38_level == 103)
        {
            if (mapSel == 0)
            {
                global.g38_level = 8;
                global.g38_path[1] = 2;
            }
            else
            {
                global.g38_level = 10;
                global.g38_path[1] = 3;
            }
        }
        else
        {
            global.g38_level = 12;
        }
        
        state = 15;
    }
}
else if (state == 15)
{
    if (t++ == 60)
    {
        t = 0;
        lvInit = true;
        state = 0;
    }
}
else if (state == 16)
{
    if (t++ == 60)
    {
        t = 0;
        instance_create(x + 24, y + 12, o38_UfoParked);
        p1 = instance_create(x + 8, y + 12, o38_Isa);
        p1.face = 1;
        var _spinner = instance_create(592, 656, o38_SpinnerNode);
        _spinner.rot = 90;
        _spinner.spd = -0.75;
        instance_create(552, 648, o38_eMine);
        instance_create(600, 600, o38_eMine);
        instance_create(712, 696, o38_eTurret);
        instance_create(600, 552, o38_eTurret);
        
        with (o38_eTurret)
            t = -12;
        
        gameMode = MODE_OVERWORLD;
        starCount = 0;
        xCamMax = room_width - 384;
        yCamMax = room_height - 216;
        var _bg = instance_create(x, y, o38_BG);
        _bg.siz = 1280;
        _bg.lv = 1;
        state = 0;
    }
}

if (state == 20)
{
    if (t++ >= 40)
    {
        t = 0;
        yCave = -((currCave + 1) * 1000);
        scr38_InstanceControl(2);
        
        if (caveType[currCave] == CAVE_STAR || caveType[currCave] == CAVE_SMALL || caveType[currCave] == CAVE_SHORTCUT)
            instance_create(72, yCave + 160, o38_Ibell);
        else
            instance_create(88, yCave + 176, o38_Ibell);
        
        set_view(0, yCave);
        state = 0;
    }
}
else if (state == 21)
{
    if (t++ >= 40)
    {
        t = 0;
        
        if (bossClear)
        {
            with (o38_Door)
                event_user(0);
        }
        
        var _gotoNextLevel = false;
        
        if (!bossClear)
        {
            if ((door.type == 1 && currCave == CAVE_STAR) || door.type >= 2)
            {
                _gotoNextLevel = true;
                
                if (door.type == 9)
                    global.g38_shortcut = true;
                
                if (global.g38_shortcut && global.g38_level == 6)
                {
                    global.g38_shortcut = false;
                    global.g38_level = 12;
                }
                else if ((global.g38_level % 2) == 0)
                {
                    global.g38_level++;
                }
                else if (global.g38_level == 1)
                {
                    global.g38_level = 101;
                }
                else if (global.g38_level == 3)
                {
                    global.g38_level = 102;
                }
                else if (global.g38_level == 5)
                {
                    global.g38_level = 103;
                }
                else if (global.g38_level == 7)
                {
                    global.g38_level = 104;
                }
                else if (global.g38_level == 9)
                {
                    global.g38_level = 105;
                }
                else if (global.g38_level == 11)
                {
                    global.g38_level = 106;
                }
                else if (global.g38_level == 13)
                {
                    global.g38_level = 14;
                }
                
                if (global.g38_level == 14)
                    room_goto(rm38_UFO_II_escape);
                else
                    room_restart();
            }
        }
        
        if (!_gotoNextLevel)
        {
            p1 = instance_create(xRespawn, yRespawn, o38_Isa);
            p1.face = 1;
            eBActivated = false;
            scr38_InstanceControl(0);
            state = 0;
        }
    }
}
else if (state == 22)
{
    if (t++ >= 40)
        scrExitToTitleScreen();
}

if (state == 50)
{
    if (stateBGM == 0)
    {
        scrBGM(bgm38_stingIntro, false);
        stateBGM = 1;
    }
    
    if (yTextOff > 32)
    {
        yTextOff -= 0.5;
    }
    else if (cutsType > 0)
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            muteBGM();
            stateBGM = 2;
            scrInputClear();
            t = 0;
            state = 51;
        }
    }
    
    if (cutsType == 0)
    {
        scrGetInput(0);
        
        if (fire2pressed || t++ >= 1000)
        {
            muteBGM();
            stateBGM = 0;
            scrInputClear();
            t = 0;
            state = 60;
            scrResetSpeedRun();
        }
    }
}
else if (state == 51)
{
    var _dcut = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o38_DCutExt);
    
    with (_dcut)
    {
        style = 3;
        fontType = 1;
        fontHeight = 16;
        textAdvance = 5;
        scrollLines = 35;
        scrollMax = scrollLines;
        yShift = -32;
        blackBG = true;
        skippable = true;
        fontType = 1;
        textLingerTime = 200;
        
        for (var n = 0; n < scrollLines; n++)
            strScroll[n] = scrStringManual("game_credits_38_" + string(n + 1), 0);
    }
    
    state += 1;
}
else if (state == 52)
{
    if (!instance_exists(oDCut))
    {
        state += 1;
        stateTimer = 60;
    }
}
else if (state == 52)
{
    if (stateTimer > 0)
        stateTimer -= 1;
    else
        state += 1;
}
else if (state == 53)
{
    scrGetInput(0);
    
    if (fire2pressed)
        scrExitToTitleScreen();
}
else if (state == 60)
{
    if (t++ >= 40)
    {
        t = 0;
        state = 10;
    }
}

if (global.g38_lives <= 0)
{
    tLvName = 0;
    
    if (tDeath == 0)
    {
        muteBGM();
        stateBGM = 2;
        scrSaveGame(0);
    }
    
    if (tDeath < 90)
    {
        tDeath++;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed && state != 22)
        {
            t = 0;
            
            with (oEnemy)
                instance_destroy();
            
            with (oHarm)
                instance_destroy();
            
            state = 22;
        }
    }
}
