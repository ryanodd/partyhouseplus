if (subState == 0)
{
    scrTransition(13, 32, 0, -1, true);
    controller = 1;
    subState = 1;
}
else if (subState == 1)
{
    if (winTimer[1])
        winTimer[1]--;
    
    if (winTimer[2])
        winTimer[2]--;
    
    if (lossTimer[1])
        lossTimer[1]--;
    
    if (lossTimer[2])
        lossTimer[2]--;
    
    if (fire2pressed)
    {
        if (wins[1] < 2 && wins[2] < 2 && losses[1] < 2 && losses[2] < 2)
        {
            scrSfx(soundTransition, 50);
            subState = 2;
            scrTransition(13, 32, 0, -1, false);
        }
        else
        {
            scrExitToTitleScreen();
        }
    }
}
else if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_2P_SETUP;
}
