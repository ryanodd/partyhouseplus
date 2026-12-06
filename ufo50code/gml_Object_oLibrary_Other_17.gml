if (substate == SUB_INIT)
{
    debugSelX = 0;
    debugSelY = 0;
    numRegularOptions = 6;
    maxTime = false;
    cheevosResetAll = 0;
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    if (pressUp)
    {
        debugSelY -= 1;
        
        if (debugSelY < 0)
            debugSelY = 0;
    }
    else if (pressDown)
    {
        debugSelY += 1;
        
        if (debugSelY > (numRegularOptions - 1))
        {
            debugSelX = 0;
            debugSelY = 0;
            scrSwitchSub(SUB_NAV_CARTS);
            exit;
        }
    }
    
    if (pressRight)
    {
        if (debugSelY == 4)
        {
            cheevosResetAll += 1;
            
            if (cheevosResetAll > 2)
                cheevosResetAll = 0;
        }
    }
    
    if (fire1pressed)
    {
        scrSwitchSub(SUB_EXIT);
    }
    else if (fire2pressed)
    {
        if (debugSelY == 0)
        {
            for (var j = 0; j < CART_ROWS; j++)
            {
                for (var i = 0; i < CART_COLS; i++)
                {
                    var cartID = i + (CART_COLS * j) + 1;
                    played[cartID] = true;
                }
            }
        }
        else if (debugSelY == 1)
        {
            for (var j = 0; j < CART_ROWS; j++)
            {
                for (var i = 0; i < CART_COLS; i++)
                {
                    var cartID = i + (CART_COLS * j) + 1;
                    played[cartID] = true;
                    winStatus[cartID] = 1;
                }
            }
        }
        else if (debugSelY == 2)
        {
            for (var j = 0; j < CART_ROWS; j++)
            {
                for (var i = 0; i < CART_COLS; i++)
                {
                    var cartID = i + (CART_COLS * j) + 1;
                    played[cartID] = true;
                    winStatus[cartID] = 2;
                }
            }
        }
        else if (debugSelY == 3)
        {
            maxTime = true;
        }
        else if (debugSelY == 4)
        {
            if (cheevosResetAll == 0)
                show_message("Steam achievements and milestones reset!");
            
            if (cheevosResetAll == 1)
                show_message("Milestones reset!");
            
            if (cheevosResetAll == 2)
                show_message("Steam achievements reset!");
            
            if (cheevosResetAll == 0)
            {
                scrOpenAccount();
                scrWriteAccount("usedTerminal", false);
                scrCloseAccount();
            }
            
            if (cheevosResetAll == 0 || cheevosResetAll == 1)
            {
                for (var i = 0; i < global.ACH_TOTAL; i++)
                    global.ach[i] = 0;
            }
            
            if (cheevosResetAll == 0 || cheevosResetAll == 2)
                steam_reset_all_stats_achievements();
        }
        else if (debugSelY == 5)
        {
            scrSwitchSub(SUB_EXIT);
        }
    }
}
else if (substate == SUB_NAV_CARTS)
{
    if (pressUp)
    {
        debugSelY -= 1;
        
        if (debugSelY < 0)
        {
            debugSelX = 0;
            debugSelY = numRegularOptions - 1;
            scrSwitchSub(SUB_NAV);
            exit;
        }
    }
    else if (pressDown)
    {
        debugSelY += 1;
        
        if (debugSelY > (CART_ROWS - 1))
            debugSelY = 0;
    }
    else if (pressLeft)
    {
        debugSelX -= 1;
        
        if (debugSelX < 0)
            debugSelX = CART_COLS - 1;
    }
    else if (pressRight)
    {
        debugSelX += 1;
        
        if (debugSelX > (CART_COLS - 1))
            debugSelX = 0;
    }
    
    if (fire1pressed)
    {
        scrSwitchSub(SUB_EXIT);
    }
    else if (fire2pressed)
    {
        var cartID = debugSelX + (CART_COLS * debugSelY) + 1;
        
        if (gameExists[cartID])
        {
            if (!played[cartID])
            {
                played[cartID] = true;
            }
            else
            {
                winStatus[cartID] += 1;
                
                if (winStatus[cartID] > 2)
                    winStatus[cartID] = 0;
            }
        }
    }
}
else if (substate == SUB_EXIT)
{
    global.goldWins = 0;
    global.cherryWins = 0;
    scrOpenCurrFile();
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        scrWriteRealManual(0, "gameWin" + string(global.mGameID[i]), winStatus[i]);
        
        if (winStatus[i] == 2)
            global.cherryWins++;
        
        if (winStatus[i] > 0)
            global.goldWins++;
        
        if (played[i])
            scrWriteRealManual(0, "gameRunCount" + string(global.mGameID[i]), 1);
        
        if (maxTime)
            scrWriteRealManual(0, "timeSum", 35996400000);
    }
    
    scrCloseCurrFile();
    scrSwitchState(STATE_GAMES);
}
