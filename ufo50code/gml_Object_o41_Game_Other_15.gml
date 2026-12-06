if (subState == 0)
{
    subState = 1;
    muteBGM();
    scrSfx(soundSizeChange, 85);
    
    with (o41_Mini)
    {
        gravityOn = false;
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
        hurtTimer = o41_Game.TRANS_GROW_IN_LENGTH + 1;
        superSmall = false;
    }
    
    scr41_Freeze();
    
    if (!timeReversed)
    {
        scrTransition(TRANS_GROW_IN_TYPE, TRANS_GROW_IN_LENGTH, 0, -50, false);
    }
    else
    {
        with (oTransition)
            instance_destroy();
        
        scrTransition(-1, 8, 0, -1, false);
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        if (global.mmLevel == LEVEL_MICRO)
        {
            futureState = STATE_PLAY;
            nuclearBlast = 0;
            whiteScreen = false;
            screenShake = false;
            prevRoom = room;
            global.mmPrevLevel = global.mmLevel;
            
            if (!interior)
                room_goto(rm41_Small);
            else
                room_goto(interior);
            
            exit;
        }
        else if (global.mmLevel == LEVEL_SMALL)
        {
            futureState = STATE_PLAY;
            interior = false;
            nuclearBlast = 0;
            whiteScreen = false;
            screenShake = false;
            prevRoom = room;
            global.mmPrevLevel = global.mmLevel;
            room_goto(rm41_Regular);
        }
    }
}
