timer++;

if ((timer % 30) == 0)
    scrFixJoyDisconnect();

oldPressUp = pressUp;
oldPressDown = pressDown;
oldPressLeft = pressLeft;
oldPressRight = pressRight;
oldFire1pressed = fire1pressed;
oldFire2pressed = fire2pressed;
oldHoldUp = holdUp;
oldHoldDown = holdDown;
oldHoldLeft = holdLeft;
oldHoldRight = holdRight;
oldFire1 = fire1;
oldFire2 = fire2;

if (global.attractMode || global.INPUT_RECORD)
    scrGetInputBoth();
else
    scrGetInputBothStart();

if (global.playbackOver)
{
    global.playbackOver = false;
    scrExitToTitleScreen();
    exit;
}

if (global.attractMode && scrInputAnyBoth())
{
    scrExitToTitleScreen();
    exit;
}

if (!global.attractModeLibrary)
{
    if (bPressStart[0] || global.steamOverlayActivated)
        scrPause(0);
    else if (bPressStart[1])
        scrPause(1);
}

if (global.attractModeLibrary)
{
    if (global.attractModeLibraryTimer++ >= (global.AM_LIB_TIME + global.AM_LIB_TIME_PER_GAME))
    {
        global.attractModeLibraryTimer = global.AM_LIB_TIME;
        
        if (global.playbackMode)
            scrInputClear();
        
        scrExitToTitleScreen();
        exit;
    }
}

scrRecordInputs();

if (global.currFile >= 1 && global.currFile <= global.NUM_PROFILES_ACCESSIBLE)
    global.backupTimer++;
