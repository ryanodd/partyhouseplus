if (subState == 0)
{
    subState = 1;
    scenarioMax = min(highestScenario, NUM_SCENARIOS - 1);
    scenarioY = min(scenarioY, scenarioMax);
}

if (subState == 1)
{
    if (pressUp)
    {
        scrSfx(soundNavi, 20);
        scr50_HoldFlicker();
        scenarioY--;
        
        if (scenarioY < 0)
            scenarioY = scenarioMax;
    }
    
    if (pressDown)
    {
        scrSfx(soundNavi, 20);
        scr50_HoldFlicker();
        scenarioY++;
        
        if (scenarioY > scenarioMax)
            scenarioY = 0;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundBattleSelect, 25);
        scr50_HoldFlicker();
        subState = 2;
    }
}

if (subState == 2)
{
    if (stateTimer++ >= 30)
        futureState = STATE_LEVEL_GEN;
}
