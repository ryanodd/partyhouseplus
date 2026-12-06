if (subState == 0)
{
    subState = 1;
    scr43_ClearGame();
    scrTransition(12, 16, 0, -1, false);
    
    if (game == GARDEN_GOAL)
        scrWin(global.GARDEN_WIN);
    
    game++;
    
    if (game >= 7)
    {
        futureState = STATE_WIN_GAME;
        exit;
    }
    else if (game <= 4)
    {
        var newOpponent = scrIRandomRange(1, 12);
        
        while (chars[newOpponent][PLAYED] || newOpponent == lastboss)
        {
            newOpponent++;
            
            if (newOpponent > 12)
                newOpponent = 1;
        }
        
        athlete[3] = newOpponent;
        chars[newOpponent][PLAYED] = true;
        newOpponent = scrIRandomRange(1, 12);
        
        while (chars[newOpponent][PLAYED] == true || newOpponent == lastboss)
        {
            newOpponent++;
            
            if (newOpponent > 12)
                newOpponent = 1;
        }
        
        athlete[4] = newOpponent;
        chars[newOpponent][PLAYED] = true;
    }
    else if (game == 5)
    {
        var newOpponent = scrIRandomRange(1, 12);
        
        while (chars[newOpponent][PLAYED] || newOpponent == lastboss)
        {
            newOpponent++;
            
            if (newOpponent > 12)
                newOpponent = 1;
        }
        
        athlete[3] = newOpponent;
        chars[newOpponent][PLAYED] = true;
        athlete[4] = ZOBO;
        chars[ZOBO][PLAYED] = true;
    }
    else if (game == 6)
    {
        athlete[3] = lastboss;
        chars[lastboss][PLAYED] = true;
        athlete[4] = BLORG;
        chars[BLORG][PLAYED] = true;
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
        futureState = STATE_MATCH_SETUP;
}
