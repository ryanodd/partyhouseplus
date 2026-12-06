if (subState == 0)
{
    scrBGM(bgm13_intro);
    cutMax = 13;
    cutIndex = 0;
    scrMessageSet("");
    cameraX = 192;
    cameraY = 0;
    camTargetObj = -4;
    camTargetX = 0;
    camTargetY = 0;
    cameraMode = CAM_STOP;
    skipCount = 0;
    
    with (o13_Background)
        visible = false;
    
    subState = 1;
}

if (subState >= 1)
{
    if (fire2)
        skipCount++;
    else
        skipCount = 0;
    
    if (skipCount >= 85)
        subState = 3;
}

if (subState == 1)
{
    scrSfx(soundText, 30, true);
    textSoundTrig = true;
    var str = scrString("intro_" + string(cutIndex + 1));
    cutText = scrMessageSet(str);
    scrMessageInsertBreaks(288);
    subState = 2;
}

if (subState == 2)
{
    stateTimer++;
    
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
        stateTimer = 0;
        cutIndex++;
        scrMessageSet("");
        
        if (cutIndex == (cutMax - 1))
        {
            muteBGM();
            scrSfx(soundIntroExclamation, 80);
        }
        
        if (cutIndex < cutMax)
            subState = 1;
        else
            subState = 3;
    }
}

if (subState == 3)
{
    mute(soundIntroExclamation);
    mute(soundText);
    
    with (o13_Background)
        visible = true;
    
    tile_layer_delete(1000000);
    tile_layer_delete(500000);
    tile_layer_delete(200000);
    tile_layer_delete(100000);
    
    if (!seenIntro)
    {
        scrResetSpeedRun();
        seenIntro = true;
    }
    
    scrSaveGame(0);
    futureState = STATE_LEVEL_SELECT;
}
