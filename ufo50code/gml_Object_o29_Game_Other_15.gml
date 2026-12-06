if (myLives > 0)
{
    futureState = STATE_LEVEL_PLAY;
    exit;
}

if (subState == 0)
{
    scrBGM(bgm29_stingLose, false);
    scrSaveGame(0);
    subState = 1;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 320)
    {
        scrTransition(-1, 30, 0, -10000, true);
        subState = 2;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        muteBGM();
        room_restart();
        futureState = STATE_LEVEL_SELECT;
        
        if (global.cheatID == 2)
            scrExitToTitleScreen();
    }
}
