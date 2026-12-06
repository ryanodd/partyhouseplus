if (subState == 0)
{
    subState = 1;
    
    if (playMode != DEMO)
        scrBGM(bgm43_gameplay);
    
    with (o43_Athlete)
    {
        disableMovement = false;
        disableAI = false;
        scrInputClear();
    }
    
    if (playMode == DEMO || (playMode == VS && numPlayers == 2))
        scrTransition(7, 32, 0, -1, true);
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        subState = 2;
        
        with (o43_Athlete)
            switchTimer = 0;
    }
}

if (subState == 2)
{
    if (playMode != DEMO && pointScore[1] >= POINT_GOAL)
    {
        futureState = STATE_MATCH_OVER;
        victor = 1;
        exit;
    }
    else if (playMode != DEMO && pointScore[2] >= POINT_GOAL)
    {
        futureState = STATE_MATCH_OVER;
        victor = 2;
        exit;
    }
    
    matchTimer++;
    
    if (instance_number(o43_BeanbagSliding) == 0)
        shotClock++;
    else
        shotClock = 0;
    
    var firstGame;
    
    if ((game == 1 && numPlayers == 1) || (game == 1 && playMode == COOP))
        firstGame = true;
    else
        firstGame = false;
    
    if (matchTimer == 100 && bagsInPlay < 1)
        bagsInPlay = 1;
    
    if (matchTimer == (300 + (firstGame * 300)) && bagsInPlay < 2)
        bagsInPlay = 2;
    
    if (matchTimer == 2800 && bagsInPlay < 3)
        bagsInPlay = 3;
    
    if (matchTimer >= 6300 && (matchTimer % 2100) == 0 && bagsInPlay >= 3 && bagsInPlay < MAX_BAGS)
        bagsInPlay++;
    
    if ((matchTimer % 700) == 0 && (!firstGame || matchTimer > 700))
    {
        with (o43_Coach)
        {
            if (!objectToThrow)
                objectToThrow = GATORADE;
        }
    }
    
    if ((matchTimer % 1200) == 0)
    {
        if (favor[1] && favor[2])
        {
            with (o43_Coach)
            {
                if (!objectToThrow)
                    objectToThrow = GATORADE_FOR_BOTH;
            }
        }
        
        if (favor[1] && !favor[2])
        {
            with (o43_Coach)
            {
                if (!objectToThrow)
                    objectToThrow = GATORADE_FOR_TEAM1;
            }
        }
        
        if (favor[2] && !favor[1])
        {
            with (o43_Coach)
            {
                if (!objectToThrow)
                    objectToThrow = GATORADE_FOR_TEAM2;
            }
        }
    }
    
    if (matchTimer == 3900)
    {
        if (favor[1] && favor[2])
        {
            with (o43_Coach)
                objectToThrow = BALLOON_FOR_BOTH;
        }
        
        if (favor[1] && !favor[2])
        {
            with (o43_Coach)
                objectToThrow = BALLOON_FOR_TEAM2;
        }
        
        if (favor[2] && !favor[1])
        {
            with (o43_Coach)
                objectToThrow = BALLOON_FOR_TEAM1;
        }
    }
}
