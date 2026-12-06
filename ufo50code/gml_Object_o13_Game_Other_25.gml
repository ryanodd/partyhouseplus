if (subState == 0)
{
    cutMax = 8;
    cutIndex = 0;
    scrMessageSet("");
    cameraX = 192;
    cameraY = 240;
    camTargetObj = -4;
    camTargetX = 0;
    camTargetY = 0;
    cameraMode = CAM_STOP;
    
    with (o13_Background)
    {
        visible = true;
        ending = true;
    }
    
    tile_layer_delete(1000000);
    tile_layer_delete(500000);
    tile_layer_delete(200000);
    tile_layer_delete(100000);
    trainSpeed = 5;
    room_height = 500;
    subState = 1;
}

if (subState == 1)
{
    scrSfx(soundText, 30, true);
    textSoundTrig = true;
    var str = scrString("ending_" + string(cutIndex + 1));
    cutText = scrMessageSet(str);
    scrMessageInsertBreaks(288);
    subState = 2;
}

if (subState == 2)
{
    if (textMessagePos == textMessageLength)
    {
        if (textSoundTrig)
        {
            mute(soundText);
            textSoundTrig = false;
        }
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        if (textSoundTrig)
        {
            mute(soundText);
            textSoundTrig = false;
        }
        
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        cutIndex++;
        scrMessageSet("");
        
        if (cutIndex == 5)
        {
            var endingHorse = instance_create(160, camera_get_view_y(view_get_camera(0)) + 88 + 16, o13_Horse);
            
            with (endingHorse)
            {
                riderSprite[0] = s13_Maria;
                objectSprite = s13_MoneyBag;
                depth = -10;
                image_speed = 0.2;
            }
        }
        
        if (cutIndex < cutMax)
        {
            subState = 1;
        }
        else
        {
            scrBGM(bgm13_ending);
            scrTransition(13, 80, 0, -5, true);
            subState = 3;
        }
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 280)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 3;
            fontType = -1;
            fontCustom = global.fontBigWestern;
            fontCustomWidth = 16;
            fontHeight = 32;
            textAdvance = 3;
            scrollLines = 33;
            scrollMax = scrollLines;
            yShift = -32;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_13_" + string(n + 1), 0);
                
                if (global.cheatID == 2 && n == 30)
                    strScroll[n] = scrStringManual("game_credits_13_31b", 0);
                
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        subState = 4;
    }
}

if (subState == 4)
{
    if (!verify(oDCut))
    {
        stateTimer = 0;
        subState++;
        endingStars = 0;
        
        for (var i = 1; i <= NUM_LEVELS; i++)
        {
            endingStars += levelsStarred[i];
            endingStars += levelsAngel[i];
            endingStars += levelsDevil[i];
        }
    }
}

if (subState == 5)
{
    stateTimer++;
    
    if (fire2pressed)
        scrExitToTitleScreen();
}
