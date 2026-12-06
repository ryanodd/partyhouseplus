if (subState == 0)
{
    scrBGM(bgm42_stingStart, false);
    subState = 1;
    portraitX[0] = 24;
    portraitX[1] = 312;
    portraitY[0] = 112;
    
    if (endState == END_P1 && global.numPlayers == 1)
    {
        if (ringsRequired == DEFAULT_RINGS_REQUIRED && startingRings == DEFAULT_STARTING_RINGS && ringDrop == DEFAULT_RING_DROP && ringDropDizzy == DEFAULT_RING_DROP_DIZZY && ringSpawnTime == DEFAULT_RING_SPAWN_TIME)
            scrWin(global.GARDEN_WIN);
    }
    
    for (var i = 0; i <= 2; i++)
    {
        teamChar[i] = team[endState][i];
        
        if (teamChar[i] >= 10)
        {
            teamChar[i] -= 10;
            teamAlt[i] = true;
        }
        else
        {
            teamAlt[i] = false;
        }
    }
}

if (subState == 1)
{
    portraitX[0] += 2;
    portraitX[1] -= 2;
    portraitY[0] -= 2;
    
    if (portraitX[0] >= 112)
        subState = 2;
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 128 && fire2pressed)
    {
        subState = 3;
        scrTransition(-1, 24, 0, -1, false);
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
    {
        futureState = STATE_DRAFT;
        exit;
    }
}
