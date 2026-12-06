if (subState == 0)
{
    subState = 1;
    
    with (o41_Mini)
    {
        gravityOn = false;
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    
    scr41_Freeze();
    scrTransition(TRANS_TRAVERSE_IN_TYPE, TRANS_TRAVERSE_IN_LENGTH, 0, -50, false);
    var _growSmall = false;
    
    if (o41_Mini.x > room_width && (microMapRight == MICROMAP_END || microMapRight == MICROMAP_PIT))
        _growSmall = true;
    
    if (o41_Mini.x < 0 && (microMapLeft == MICROMAP_END || microMapLeft == MICROMAP_PIT))
        _growSmall = true;
    
    if (o41_Mini.y < 0 || o41_Mini.y > room_height)
        _growSmall = true;
    
    if (_growSmall)
    {
        muteBGM();
        scrSfx(soundSizeChange, 85);
    }
    else
    {
        scrSfx(soundNextScreen, 85);
        
        if (verify(o41_Mini))
        {
            if (o41_Mini.x > room_width && microMapRight != MICROMAP_END && shrinkRightBGM != shrinkBGM)
            {
                suppressBgmChange = false;
                muteBGM();
            }
            else if (o41_Mini.x < 0 && microMapLeft != MICROMAP_END && shrinkLeftBGM != shrinkBGM)
            {
                suppressBgmChange = false;
                muteBGM();
            }
            else if (o41_Mini.y > room_height && o41_Mini.x >= (room_width / 2) && shrinkRightBGM != shrinkBGM)
            {
                suppressBgmChange = false;
                muteBGM();
            }
            else if (o41_Mini.y > room_height && o41_Mini.x < (room_width / 2) && shrinkLeftBGM != shrinkBGM)
            {
                suppressBgmChange = false;
                muteBGM();
            }
            else
            {
                suppressBgmChange = true;
            }
        }
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        scrTransition(-1, 8, 0, -50, false);
        subState = 2;
        exit;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (verify(o41_Mini))
        {
            if (o41_Mini.x > room_width)
            {
                if (microMapRight != MICROMAP_END)
                    microAdvanceDirection = 1;
                else
                    microAdvanceDirection = 0;
            }
            
            if (o41_Mini.x < 0)
            {
                if (microMapLeft != MICROMAP_END)
                    microAdvanceDirection = -1;
                else
                    microAdvanceDirection = 0;
            }
            
            if (o41_Mini.y > room_height)
            {
                if (o41_Mini.x >= (room_width / 2))
                    microAdvanceDirection = 1;
                else
                    microAdvanceDirection = -1;
            }
            
            microTraverseY = o41_Mini.y;
            
            if (room == rm41_MicroLamp4)
                microTraverseY -= 1184;
        }
        
        if (microInterior)
            microInteriorDepth += microAdvanceDirection;
        
        prevRoom = room;
        global.mmPrevLevel = global.mmLevel;
        
        if (!interior)
            room_goto(rm41_Small);
        else
            room_goto(interior);
        
        exit;
    }
}
