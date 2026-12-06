if (!verify(o03_Mas))
    exit;

if (global.g03_lives < 0)
    exit;

if (tDelay > 0)
{
    tDelay--;
    exit;
}

if (phase == 0)
{
    o03_Mas.timeActive = false;
    global.g03_timeSec += o03_Mas.timeSec;
    
    if (global.g03_timeSec >= 60)
    {
        global.g03_timeSec -= 60;
        global.g03_timeMin++;
    }
    
    global.g03_timeMin += o03_Mas.timeMin;
    var minString = string_format(o03_Mas.timeMin, 2, 0);
    minString = string_replace_all(minString, " ", "0");
    var secString = string_format(o03_Mas.timeSec, 2, 0);
    secString = string_replace_all(secString, " ", "0");
    timeString = minString + ":" + secString;
    global.g03_score = o03_Mas.points;
    scoreString = string_format(global.g03_score, 5, 0);
    scoreString = string_replace_all(scoreString, " ", "0");
    global.g03_bonus += o03_Mas.coffeeCount;
    coffeeString = string(o03_Mas.coffeeCount) + "/" + "8";
    coffeeNum = o03_Mas.coffeeCount;
    
    if (verify(o03_Ufo))
    {
        ufoX = o03_Ufo.x;
        ufoY = o03_Ufo.y;
        ufoSIndex = o03_Ufo.sprite_index;
        ufoIIndex = o03_Ufo.image_index;
        
        with (o03_Ufo)
            instance_destroy();
    }
    
    phase = 1;
}
else if (phase == 1)
{
    if (t < 4)
    {
        t++;
    }
    else
    {
        with (o03_Mas)
            scrSfx(soundLevelEnd, 80);
        
        t = 0;
        
        if (wid < 176)
        {
            wid += 16;
        }
        else
        {
            wid = 384;
            phase = 2;
        }
    }
}
else if (phase >= 2 && phase < 5)
{
    if (t < 60)
    {
        t++;
    }
    else
    {
        t = 0;
        phase++;
        
        if (phase == 5)
        {
            with (o03_Mas)
                scrSfx(soundPressButton, 80);
        }
    }
}
else if (phase == 5)
{
    if (t < 20)
    {
        t++;
    }
    else
    {
        t = 0;
        
        if (cdraw == 1)
            cdraw = 0;
        else
            cdraw = 1;
    }
    
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (o03_Mas.currWorld != 4 || global.cheatID == 1)
            muteBGM();
        
        t = 0;
        phase = 6;
    }
}
else if (phase == 6)
{
    if (t++ >= 60)
    {
        t = 0;
        scrSaveGame(0);
        
        if (room == rm03_UFO_w1)
        {
            room_goto(rm03_UFO_w2);
        }
        else if (room == rm03_UFO_w2)
        {
            room_goto(rm03_UFO_w3);
        }
        else if (room == rm03_UFO_w3)
        {
            room_goto(rm03_UFO_w4);
        }
        else if (room == rm03_UFO_w4)
        {
            room_goto(rm03_UFO_w5);
        }
        else if (global.cheatID == 1)
        {
            scrExitToTitleScreen();
        }
        else
        {
            set_xview(3840);
            phase = 10;
            
            if (global.g03_bonus < 40)
            {
                scrWin(global.GOLD_WIN);
                endStyle = 0;
            }
            else
            {
                scrWin(global.CHERRY_WIN);
                endStyle = 1;
            }
            
            scrSaveGame(0);
        }
    }
}
else if (phase == 10)
{
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 216;
        scrollLines = 32;
        scrollMax = scrollLines;
        blackBG = false;
        skippable = true;
        fontType = 1;
        fontHeight = 16;
        
        for (var n = 0; n < scrollLines; n++)
            strScroll[n] = scrStringManual("game_credits_3_" + string(n + 1), 0);
    }
    
    phase = 11;
}
else if (phase == 11)
{
    if (!instance_exists(oDCut))
        phase = 12;
}
else if (phase == 12)
{
    if (t++ >= 60)
    {
        draw_set_colour(c_white);
        scrHighscore(global.currGameID, o03_Mas.points, -1);
        scrExitToTitleScreen();
    }
}
