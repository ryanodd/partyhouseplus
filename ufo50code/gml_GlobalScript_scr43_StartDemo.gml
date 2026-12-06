function scr43_StartDemo()
{
    returnState = state;
    returnMode = playMode;
    returnNumPlayers = numPlayers;
    returnUseDraft = useDraft;
    game = 1;
    playMode = DEMO;
    
    for (var i = 1; i <= 4; i++)
    {
        var redundant;
        
        do
        {
            athlete[i] = scrIRandomRange(1, 14);
            redundant = false;
            var j = i - 1;
            
            while (j >= 1)
            {
                if (athlete[i] == athlete[j])
                    redundant = true;
                
                j--;
            }
        }
        until (!redundant);
    }
    
    state = STATE_MATCH_SETUP;
    futureState = state;
    prevState = state;
    subState = 0;
    stateTimer = 0;
}
