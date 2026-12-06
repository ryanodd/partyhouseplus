function scr42_AIExecuteInputs()
{
    if (stopTimer)
    {
        aiDirection = 0;
        stopTimer--;
        
        if (stopTimer == 0)
            aiDirection = faceDirection;
    }
    
    if (aiDirection == RIGHT)
        holdRight = true;
    else if (aiDirection == LEFT)
        holdLeft = true;
    
    if (fire1Timer)
    {
        fire1 = true;
        fire1Timer--;
    }
    else
    {
        fire1released = true;
    }
    
    if (fire2Timer)
    {
        fire2 = true;
        fire2Timer--;
    }
    else
    {
        fire2released = true;
    }
    
    if (upTimer)
    {
        holdUp = true;
        upTimer--;
    }
    
    if (downTimer)
    {
        holdDown = true;
        downTimer--;
    }
}
