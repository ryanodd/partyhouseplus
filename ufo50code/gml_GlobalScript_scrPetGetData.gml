function scrPetGetData()
{
    numPlayed = 0;
    playedList = false;
    numGarden = 0;
    gardenList = false;
    numGold = 0;
    goldList = false;
    numCherry = 0;
    cherryList = false;
    scrOpenCurrFile();
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        var playcount = scrReadRealManual(0, "gameRunCount" + string(i), 0);
        
        if (playcount > 0)
        {
            numPlayed++;
            playedList[i] = true;
        }
        else
        {
            playedList[i] = false;
        }
        
        var _gardenWin = scrReadReal("gardenWin" + string(i), 0);
        
        if (_gardenWin == 1)
        {
            numGarden++;
            gardenList[i] = true;
        }
        else
        {
            gardenList[i] = false;
        }
        
        var _gameWin = scrReadReal("gameWin" + string(i), 0);
        
        if (_gameWin > 0)
        {
            numGold++;
            goldList[i] = true;
        }
        else
        {
            goldList[i] = false;
        }
        
        if (_gameWin > 1)
        {
            numCherry++;
            cherryList[i] = true;
        }
        else
        {
            cherryList[i] = false;
        }
    }
    
    scrCloseCurrFile();
    tree = floor(numPlayed / 10);
}
