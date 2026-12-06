if (subState == 0)
{
    subState = 1;
    scrSaveGame(0);
    scrTransition(9, 128, 0, -1, false);
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        mute(soundGameOver);
        scr48_ClearObjects();
        scr48_InitVariables();
        futureState = STATE_LEVEL_GEN;
    }
}
