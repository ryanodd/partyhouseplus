if (subState == 0)
{
    subState = 1;
    
    if (prevState != STATE_MATCH_OVER)
        levelSel = 1;
    
    levelMin = 1;
    levelMax = LAST_LEVEL;
}

if (subState == 1)
{
    if (pressRight)
    {
        scrSfx(sfx_navi01, 20);
        levelSel++;
        
        if (levelSel > levelMax)
            levelSel = levelMin;
    }
    else if (pressLeft)
    {
        scrSfx(sfx_navi01, 20);
        levelSel--;
        
        if (levelSel < levelMin)
            levelSel = levelMax;
    }
    else if (fire2pressed)
    {
        level = levelSel;
        futureState = STATE_LEVEL_GEN;
        skipStreakMenu = true;
    }
}
