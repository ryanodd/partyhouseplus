if (subState == 0)
{
    subState = 1;
    pointCounter = 0;
    hp = 1;
    set_view(0, 0);
}

if (subState == 1)
{
    if (lvlUnlockTimer)
        lvlUnlockTimer--;
    
    if (newLifeRecordTimer)
        newLifeRecordTimer--;
    
    if (pressDown)
    {
        scrSfx(soundNavi, 50);
        lvl++;
        
        if (lvl == 2)
            lvl = 3;
        
        if (lvl > 11)
            lvl = 1;
    }
    
    if (pressUp)
    {
        scrSfx(soundNavi, 50);
        lvl--;
        
        if (lvl == 2)
            lvl = 1;
        
        if (lvl < 1)
            lvl = 11;
    }
    
    if (fire2pressed && lvl > highestLevel[global.numPlayers])
        scrSfx(soundNope, 60);
    
    if (fire2pressed && lvl <= highestLevel[global.numPlayers])
    {
        holdToQuitMessage = 0;
        
        if (lvl < highestLevel[global.numPlayers] && lvl != 11)
            holdToQuitMessage = 192;
        
        scrSfx(soundSelect, 60);
        
        if (numPlayers == 1)
            currPlayer = 0;
        else
            currPlayer = 1;
        
        myLives = bestScores[global.numPlayers][lvl] - 1;
        
        if (lvl != 10)
            futureState = STATE_LEVEL_INTRO;
        else
            futureState = STATE_MIDDLE_SCENE;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_MODE_SELECT;
}
