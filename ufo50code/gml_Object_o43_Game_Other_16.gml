if (subState == 0)
{
    subState = 1;
    
    if (numPlayers == 2 && playMode == VS)
        scrBGM(bgm43_stingWin, false);
    else if (victor == 1)
        scrBGM(bgm43_stingWin, false);
    else if (victor == 2)
        scrBGM(bgm43_stingLose, false);
}

if (subState == 1)
{
    with (o43_Athlete)
    {
        if (team == other.victor && !jumping)
        {
            jumping = true;
            jumpTimer = 0;
            disableMovement = true;
            deltaX = 0;
            deltaY = 0;
            jumpDir = 0;
        }
        
        if (team != other.victor)
        {
            crying = true;
            jumping = false;
            jumpDelta = 0;
            jumpTimer = 0;
        }
        
        disableAI = true;
        disableMovement = true;
        throwing = false;
        releasing = false;
        deltaX = 0;
        deltaY = 0;
    }
    
    stateTimer++;
    
    if (stateTimer > 210)
    {
        bagsInPlay = 0;
        
        if (playMode == VS && numPlayers == 2)
        {
            subState = 2;
            scrTransition(-1, 24, 0, -2, false);
        }
        else if (victor == 1)
        {
            futureState = STATE_NEXT_GAME;
            
            if ((pointScore[1] - pointScore[2]) >= 6)
                blowouts++;
        }
        else
        {
            futureState = STATE_GAME_OVER;
        }
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (useDraft)
            futureState = STATE_DRAFT;
        else
            futureState = STATE_FREE_PICK;
    }
}
