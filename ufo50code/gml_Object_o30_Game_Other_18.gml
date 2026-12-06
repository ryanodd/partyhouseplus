if (subState == 0)
{
    subState = 1;
    selY = 0;
    scrSaveGame(0);
}

if (subState == 1)
{
    if (!verify(o30_PlayerDie))
    {
        subState = 2;
        scrTransition(13, 32, 0, 11, false);
        scr30_ClearArena();
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        subState = 3;
        
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
    }
}

if (subState == 3)
{
    if (!ver(o30_PlayerDie))
    {
        if (numPlayers == 1)
        {
            if (pressUp || pressDown)
            {
                scrSfx(soundNaviB, 20);
                selY = !selY;
            }
            
            if (fire2pressed)
            {
                if (selY == 0)
                {
                    lvl = 1;
                    futureState = STATE_INTRO;
                    state = STATE_INTRO;
                    subState = 1;
                    stateTimer = 0;
                    money = START_MONEY;
                    prize = 100;
                    
                    for (var i = 0; i < NUM_GEAR; i++)
                        gear[i] = false;
                    
                    exit;
                }
                else
                {
                    scrExitToTitleScreen();
                    exit;
                }
            }
        }
        else if (fire2pressed)
        {
            losses[controller]++;
            lossTimer[controller] = 128;
            futureState = STATE_2P_STATS;
        }
    }
}
