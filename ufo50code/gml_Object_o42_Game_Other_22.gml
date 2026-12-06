if (subState == 0)
{
    scrBGM(bgm42_stingStart, false);
    subState = 1;
    portraitX[0] = 24;
    portraitX[1] = 360;
    
    if (team[0][0] < 10)
    {
        char[0] = team[0][0];
        alt[0] = false;
    }
    else
    {
        char[0] = team[0][0] - 10;
        alt[0] = true;
    }
    
    char0 = char[0];
    
    if (team[1][0] < 10)
    {
        char[1] = team[1][0];
        alt[1] = false;
    }
    else
    {
        char[1] = team[1][0] - 10;
        alt[1] = true;
    }
    
    char1 = char[1];
    teamIndex[0] = 0;
    teamIndex[1] = 0;
}

if (subState == 1)
{
    portraitX[0] += 3;
    portraitX[1] -= 3;
    
    if (portraitX[0] >= 120)
        subState = 2;
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        subState = 3;
        scrTransition(-1, 24, 0, -1, false);
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
    {
        futureState = STATE_LEVEL_GEN;
        exit;
    }
}
