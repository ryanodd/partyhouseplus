if (subState == 0)
{
    subState = 1;
    
    if (lvl != 1)
        myLivesDelta = AFTER_LEVEL_LIFE_BONUS;
    else
        myLivesDelta = 0;
    
    set_view(0, 0);
    lvlUnlockTimer = 0;
    newLifeRecordTimer = 0;
    newLifeRecordLvl = 0;
    scr29_ClearLevel();
}

if (subState == 1)
{
    if (myLivesDelta == 0)
        subState = 2;
    
    stateTimer++;
    
    if (stateTimer >= 16)
    {
        myLives++;
        myLivesDelta--;
        stateTimer = 0;
    }
}

if (subState == 2)
{
    if (fire2pressed)
    {
        subState++;
        scrTransition(-1, 30, 0, -100, false);
    }
    
    if (fire1pressed)
    {
        scrSfx(soundCancel, 60);
        futureState = STATE_LEVEL_SELECT;
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
        futureState = STATE_LEVEL_GEN;
}
