var _xv = camera_get_view_x(view_get_camera(0));

if (state == 0)
{
    if (t++ >= 90)
    {
        scrBGM(stageBgm[level]);
        t = 0;
        instance_create(x, y, o46_Trans);
        state = 1;
    }
}
else if (state == 1)
{
    camMode = 1;
    spdIntro -= 0.17;
    xIntro += spdIntro;
    
    if (xIntro >= x)
    {
        if (global.numPlayers == 1)
        {
            p1 = instance_create(x + 8, y + 8, o46_pShip);
            p1.num = 0;
            yShipRef[0] = p1.y;
        }
        else
        {
            p1 = instance_create(x + 8, (y + 8) - 8, o46_pShip);
            p1.num = 0;
            yShipRef[0] = p1.y;
            p2 = instance_create(x + 8, y + 8 + 8, o46_pShip);
            p2.num = 1;
            p2.sprite_index = s46_Player2;
            yShipRef[1] = p2.y;
        }
        
        shipLife[0] = 2;
        shipDead[0] = false;
        shipLife[1] = 2;
        shipDead[1] = false;
        drawHUD = true;
        depth = -1000;
        state = 10;
    }
}
else if (state == 10)
{
    enemy_control(_xv);
    
    if (warningState == 0 && (level == 0 || level == 2 || level == 4))
    {
        if (camera_get_view_x(view_get_camera(0)) > (room_width - 576))
        {
            scrBGM(bgm46_boss);
            warningState = 1;
        }
    }
    else if (warningState == 1)
    {
        if (warningTime++ > 230)
            warningState = 2;
    }
    
    var _gameover = false;
    
    if (global.numPlayers == 1 && shipDead[0])
        _gameover = true;
    
    if (global.numPlayers == 2 && shipDead[0] && shipDead[1])
        _gameover = true;
    
    if (_gameover)
    {
        if (global.g46_continues > 0 || global.g46_practice > 0)
        {
            if (t++ >= 120)
            {
                if (global.g46_practice == 0)
                {
                    t = 0;
                    
                    if (global.g46_score[0] > global.g46_scoretop[0])
                        global.g46_scoretop[0] = global.g46_score[0];
                    
                    if (global.g46_score[1] > global.g46_scoretop[1])
                        global.g46_scoretop[1] = global.g46_score[1];
                    
                    global.g46_score[0] = 0;
                    global.g46_score[1] = 0;
                    global.g46_photochain = 0;
                    global.g46_continues--;
                    room_restart();
                }
                else
                {
                    scrExitToTitleScreen();
                }
            }
        }
        else
        {
            if (global.attractMode)
            {
                scrExitToTitleScreen();
                exit;
            }
            
            if (global.g46_practice == 0)
            {
                if (global.g46_score[0] > global.g46_scoretop[0])
                    global.g46_scoretop[0] = global.g46_score[0];
                
                if (global.g46_score[1] > global.g46_scoretop[1])
                    global.g46_scoretop[1] = global.g46_score[1];
            }
            
            state = 20;
        }
    }
}
else if (state == 20)
{
    enemy_control(_xv);
    scrGetInput(0);
    
    if (fire2pressed)
    {
        scrSaveGame(0);
        scrHighscore(46, global.g46_scoretop[0], global.g46_scoretop[1]);
        scrExitToTitleScreen();
    }
}
else if (state == 30)
{
    if (t++ >= 30)
    {
        scrBGM(bgm46_map);
        t = 0;
        state = 31;
    }
}
else if (state == 31)
{
    scrGetInput(0);
    
    if (t++ >= 30)
    {
        t = 0;
        mapCursor *= -1;
    }
    
    if (fire2pressed)
    {
        muteBGM();
        t = 0;
        state = 0;
    }
}
else if (state == 50)
{
    scrGetInput(0);
    
    if (pressUp)
        menuSel--;
    else if (pressDown)
        menuSel++;
    
    menuSel = scrWrap(menuSel, 5);
    
    if (fire2pressed)
    {
        global.g46_map = false;
        global.g46_practice = 2;
        room_goto(stageRoom[menuSel]);
    }
}
else if (state == 60)
{
    if (t++ >= 60)
    {
        scrBGM(bgm46_prologue);
        scrInputClear();
        t = 0;
        state = 61;
    }
}
else if (state == 61)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 2;
            scrollX = 192;
            scrollLines = 30;
            scrollCentered = true;
            scrollSpeed = 0.15;
            depth = -1100;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_46_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        state = 62;
        currPhotoID = 1;
        polaroidTimer = 0;
        polaroidX = scrChoose(40, 48, 56, 64, 72, 312, 320, 328, 336, 344);
        polaroidY = scrChoose(40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136, 144, 152);
    }
}
else if (state == 62)
{
    if (polaroidTimer++ >= 110)
    {
        polaroidTimer = 0;
        
        if (currPhotoID < (array_length(global.g46_photoSprite) - 1))
        {
            polaroidX = scrChoose(40, 48, 56, 64, 72, 312, 320, 328, 336, 344);
            polaroidY = scrChoose(40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136, 144, 152);
            currPhotoID++;
        }
        else
        {
            polaroidX = -80;
            polaroidY = -80;
        }
    }
    
    if (!verify(oDCut))
        state = 63;
}
else if (state == 63)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (global.g46_score[0] > global.g46_scoretop[0])
            global.g46_scoretop[0] = global.g46_score[0];
        
        if (global.g46_score[1] > global.g46_scoretop[1])
            global.g46_scoretop[1] = global.g46_score[1];
        
        scrSaveGame(0);
        scrHighscore(46, global.g46_scoretop[0], global.g46_scoretop[1]);
        scrExitToTitleScreen();
    }
}

if (extFlash > 0)
    extFlash--;
