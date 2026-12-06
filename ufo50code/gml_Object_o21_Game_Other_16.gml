if (subState == 0)
{
    subState = 1;
    wins[1] = 0;
    wins[2] = 0;
    currRound = 1;
    
    with (o21_Camera)
    {
        x = 0;
        y = 0;
    }
    
    scrTransition(2, 32, 0, -1, true);
}

if (subState == 1)
{
    if (pressLeft || pressRight)
        scrSfx(soundItemNavi, 10);
    
    if (pressLeft)
        numRounds -= 2;
    
    if (pressRight)
        numRounds += 2;
    
    if (numRounds < 1)
        numRounds = 9;
    
    if (numRounds > 9)
        numRounds = 1;
    
    if (fire2pressed)
    {
        scrSfx(soundItemEquip, 15);
        scrTransition(4, 32, 0, -1, false);
        subState = 2;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_LEVEL_GEN;
}
