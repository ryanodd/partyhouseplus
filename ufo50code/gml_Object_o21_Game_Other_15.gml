if (subState == 0)
{
    wins[endCondition]++;
    currRound++;
    subState++;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer > 136)
    {
        scrTransition(4, 32, 0, -1, false);
        subState++;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (wins[1] >= ceil(numRounds / 2) || wins[2] >= ceil(numRounds / 2))
            futureState = STATE_WAR_OVER;
        else
            futureState = STATE_LEVEL_GEN;
    }
}
