if (subState == 0)
{
    subState = 1;
    inDungeon = false;
    boughtMapPart = false;
    scrTransition(7, 128, 0, -1, true);
    
    with (o48_UFO)
    {
        image_index = 1;
        landY = y;
        timer = 0;
        accel = 5;
        y -= 280;
    }
    
    scr48_SetVisibility();
    timer = 0;
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        scrSfxLoop(soundUFODrop, 10);
        subState = 2;
        
        with (o48_UFO)
            shadowOn = true;
    }
    
    timer = 0;
}

if (subState == 2)
{
    with (o48_UFO)
    {
        accel -= 0.043;
        y += accel;
        
        if (y >= landY)
        {
            mute(other.soundUFODrop);
            scrSfx(other.soundUFOLand, 20);
            y = landY;
            other.subState = 3;
            image_index = 0;
            shadowOn = false;
        }
    }
    
    timer = 0;
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        scrBGM(bgm48_overworld);
        scrResetSpeedRun();
        stateTimer = 0;
        
        if (!firstPlay)
        {
            with (o48_Spaceman)
            {
                disableMovement = false;
                visible = true;
                hurtTimer = 24;
            }
            
            futureState = STATE_PLAY;
        }
        else
        {
            with (o48_Spaceman)
            {
                visible = true;
                hurtTimer = 24;
            }
            
            firstPlay = false;
            subState = 4;
        }
    }
    
    timer = 0;
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        futureState = STATE_MESSAGE;
        scr48_MessageLocal("opening", 0);
    }
    
    timer = 0;
}
