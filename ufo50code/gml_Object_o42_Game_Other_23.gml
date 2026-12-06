if (subState == 0)
{
    scrBGM(bgm42_stingStart, false);
    subState = 1;
    portraitX[0] = 24;
    portraitX[1] = 360;
    
    if (endState == END_P1 || endState == END_P2)
        rrIndex++;
    
    if (rrIndex > 8)
        rrIndex = 0;
    
    for (var i = 0; i <= 1; i++)
    {
        var teamMember = ROUND_ROBIN[rrIndex][i];
        char[i] = team[i][teamMember];
        
        if (char[i] < 10)
        {
            alt[i] = false;
        }
        else
        {
            char[i] -= 10;
            alt[i] = true;
        }
    }
    
    char0 = char[0];
    char1 = char[1];
    
    if (NUM_FIGHTERS == 3)
    {
        char[2] = char[1];
        char2 = char[2];
        alt[2] = alt[1];
    }
    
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
    
    if (stateTimer >= 160)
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
