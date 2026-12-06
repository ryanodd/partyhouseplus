if (subState == 0)
{
    subState = 1;
    scr49_ClearObjects();
    scrSaveGame(0);
}

if (subState == 1)
{
    stateTimer++;
    
    if (fire2pressed && stateTimer >= 120)
    {
        scrHighscore(49, totalScore, -1);
        scrExitToTitleScreen();
    }
}
