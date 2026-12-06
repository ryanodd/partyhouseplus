if (subState == 0)
{
    cutMax = 4;
    cutIndex = 0;
    scrMessageSet("");
    cameraX = 192;
    cameraY = 108;
    camTargetObj = -4;
    camTargetX = 0;
    camTargetY = 0;
    cameraMode = CAM_STOP;
    subState = 1;
}

if (subState == 1)
{
    scrSfx(soundText, 30, true);
    textSoundTrig = true;
    var str = scrString("climax_" + string(cutIndex + 1));
    
    if (cutIndex == 3 && global.language != global.LANG_JAPANESE)
        str = "\"" + str + "\"";
    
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
        
        if (cutIndex < cutMax)
        {
            if (cutIndex != 2)
            {
                subState = 1;
            }
            else
            {
                scrSfx(soundGroundShake, 50);
                subState = 4;
            }
        }
        else
        {
            subState = 3;
        }
    }
}

if (subState == 3)
    futureState = STATE_LEVEL_SELECT;

if (subState == 4)
{
    stateTimer++;
    cameraX = 192 + scrIRandomRange(-2, 2);
    cameraY = 108 + scrIRandomRange(-2, 2);
    
    if (stateTimer >= 80)
    {
        scrSfx(soundExplosionCutscene, 50);
        cameraX = 192;
        cameraY = 108;
        subState = 1;
    }
}
