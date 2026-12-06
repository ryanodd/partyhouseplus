function scrCheckForAch()
{
    trace("Attempting to check for achievements...");
    var achObtained = false;
    
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    scrOpenCurrFile();
    trace("Checking for achievements...");
    var numPlayed = 0;
    var winStatus = 0;
    var numGold = 0;
    var numCherry = 0;
    var highScoreRank = 11;
    var highestRank = 11;
    
    for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
    {
        if (scrReadRealManual(0, "gameRunCount" + string(global.mGameID[i]), 0) > 0)
            numPlayed++;
        
        winStatus = scrReadRealManual(0, "gameWin" + string(global.mGameID[i]), 0);
        
        if (winStatus > 0)
            numGold++;
        
        if (winStatus > 1)
            numCherry++;
        
        highScoreRank = scrReadRealManual(0, "highScoreRank" + string(global.mGameID[i]), 11);
        
        if (highScoreRank < highestRank)
            highestRank = highScoreRank;
    }
    
    scrOpenAccount();
    var usedTerminal = scrReadAccount("usedTerminal", false);
    scrCloseAccount();
    trace("Number of games played: ", string(numPlayed));
    
    if (numPlayed >= 1)
    {
        if (scrAch(global.ACH_OPEN_1))
            achObtained = true;
    }
    
    if (numPlayed >= 25)
    {
        if (scrAch(global.ACH_OPEN_25))
            achObtained = true;
    }
    
    if (numPlayed >= 50)
    {
        if (scrAch(global.ACH_OPEN_50))
            achObtained = true;
    }
    
    if (numGold >= 1)
    {
        if (scrAch(global.ACH_GOLD_1))
            achObtained = true;
    }
    
    if (numGold >= 2)
    {
        if (scrAch(global.ACH_GOLD_2))
            achObtained = true;
    }
    
    if (numGold >= 3)
    {
        if (scrAch(global.ACH_GOLD_3))
            achObtained = true;
    }
    
    if (numGold >= 4)
    {
        if (scrAch(global.ACH_GOLD_4))
            achObtained = true;
    }
    
    if (numGold >= 5)
    {
        if (scrAch(global.ACH_GOLD_5))
            achObtained = true;
    }
    
    if (numGold >= 10)
    {
        if (scrAch(global.ACH_GOLD_10))
            achObtained = true;
    }
    
    if (numGold >= 15)
    {
        if (scrAch(global.ACH_GOLD_15))
            achObtained = true;
    }
    
    if (numGold >= 20)
    {
        if (scrAch(global.ACH_GOLD_20))
            achObtained = true;
    }
    
    if (numGold >= 30)
    {
        if (scrAch(global.ACH_GOLD_30))
            achObtained = true;
    }
    
    if (numGold >= 40)
    {
        if (scrAch(global.ACH_GOLD_40))
            achObtained = true;
    }
    
    if (numGold >= 50)
    {
        if (scrAch(global.ACH_GOLD_50))
            achObtained = true;
    }
    
    if (numCherry >= 1)
    {
        if (scrAch(global.ACH_CHERRY_1))
            achObtained = true;
    }
    
    if (numCherry >= 2)
    {
        if (scrAch(global.ACH_CHERRY_2))
            achObtained = true;
    }
    
    if (numCherry >= 3)
    {
        if (scrAch(global.ACH_CHERRY_3))
            achObtained = true;
    }
    
    if (numCherry >= 4)
    {
        if (scrAch(global.ACH_CHERRY_4))
            achObtained = true;
    }
    
    if (numCherry >= 5)
    {
        if (scrAch(global.ACH_CHERRY_5))
            achObtained = true;
    }
    
    if (numCherry >= 10)
    {
        if (scrAch(global.ACH_CHERRY_10))
            achObtained = true;
    }
    
    if (numCherry >= 15)
    {
        if (scrAch(global.ACH_CHERRY_15))
            achObtained = true;
    }
    
    if (numCherry >= 20)
    {
        if (scrAch(global.ACH_CHERRY_20))
            achObtained = true;
    }
    
    if (numCherry >= 30)
    {
        if (scrAch(global.ACH_CHERRY_30))
            achObtained = true;
    }
    
    if (numCherry >= 40)
    {
        if (scrAch(global.ACH_CHERRY_40))
            achObtained = true;
    }
    
    if (numCherry >= 50)
    {
        if (scrAch(global.ACH_CHERRY_50))
            achObtained = true;
    }
    
    if (highestRank <= 10)
    {
        if (scrAch(global.ACH_SCORE_ANY))
            achObtained = true;
    }
    
    if (highestRank <= 3)
    {
        if (scrAch(global.ACH_SCORE_TOP_3))
            achObtained = true;
    }
    
    if (highestRank <= 1)
    {
        if (scrAch(global.ACH_SCORE_FIRST))
            achObtained = true;
    }
    
    if (usedTerminal)
    {
        if (scrAch(global.ACH_TERMINAL))
            achObtained = true;
    }
    
    var numAch = 0;
    
    for (var i = 0; i < global.ACH_TOTAL; i++)
    {
        if (global.ach[i] != 0)
            numAch++;
    }
    
    if (numAch >= (global.ACH_TOTAL - 1))
    {
        trace("MASTER OF PLAY", string(numAch));
        
        if (scrAch(global.ACH_ALL))
            achObtained = true;
    }
    
    scrCloseCurrFile();
    
    if (global.steamReady)
    {
        var _achSteamID = "";
        
        for (var i = 0; i < global.ACH_TOTAL; i++)
        {
            _achSteamID = scrGetSteamAchID(i);
            
            if (_achSteamID != "")
            {
                if (global.ach[i] == 0)
                {
                    if (steam_get_achievement(_achSteamID))
                        global.ach[i] = 1;
                }
                
                if (!steam_get_achievement(_achSteamID))
                {
                    if (global.ach[i] == 1)
                        steam_set_achievement(_achSteamID);
                }
            }
        }
    }
    
    if (achObtained)
        scrSaveAch();
    
    return achObtained;
}
