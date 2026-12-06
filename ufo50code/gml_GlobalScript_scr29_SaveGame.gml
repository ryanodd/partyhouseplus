function scr29_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o29_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o29_Game)
        {
            scrWriteReal("p" + string(global.numPlayers) + "_saveStatus", 1);
            
            for (var p = 1; p <= 2; p++)
            {
                for (var i = 1; i <= 11; i++)
                    scrWriteReal("p" + string(p) + "_best_" + string(i), bestScores[p][i]);
                
                scrWriteReal("p" + string(p) + "_highestLevel", highestLevel[p]);
                
                if (p == global.numPlayers && lvl >= 11 && myLives > finalLives[p])
                    finalLives[p] = myLives;
                
                scrWriteReal("p" + string(p) + "_finalLives", finalLives[p]);
                
                for (var i = 3; i <= 12; i++)
                {
                    var _delta = -99;
                    
                    if (i == 12 && finalLives[p] != 0)
                    {
                        _delta = (finalLives[p] + 1) - bestScores[p][11];
                    }
                    else if (i <= 11 && bestScores[p][i] != 0)
                    {
                        if (i == 3)
                            _delta = bestScores[p][3] - bestScores[p][1];
                        else
                            _delta = bestScores[p][i] - bestScores[p][i - 1];
                    }
                    
                    if (_delta > bestLifeDelta[p])
                        bestLifeDelta[p] = _delta;
                    
                    scrWriteReal("p" + string(p) + "_bestLifeDelta", bestLifeDelta[p]);
                }
            }
            
            var _highestLevel;
            
            if (highestLevel[1] >= highestLevel[2])
                _highestLevel = highestLevel[1];
            else
                _highestLevel = highestLevel[2];
            
            var levelString;
            
            if (_highestLevel <= 2)
                levelString = "1-A";
            else if (_highestLevel == 3)
                levelString = "1-B";
            else if (_highestLevel == 4)
                levelString = "1-C";
            else if (_highestLevel == 5)
                levelString = "2-A";
            else if (_highestLevel == 6)
                levelString = "2-B";
            else if (_highestLevel == 7)
                levelString = "2-C";
            else if (_highestLevel == 8)
                levelString = "3-A";
            else if (_highestLevel == 9)
                levelString = "3-B";
            else if (_highestLevel == 10)
                levelString = "4-A";
            else if (_highestLevel >= 11)
                levelString = "4-B";
            else
                levelString = "??";
            
            scrSetRecord(false, levelString);
            var _finalLives;
            
            if (finalLives[1] >= finalLives[2])
                _finalLives = finalLives[1];
            else
                _finalLives = finalLives[2];
            
            scrSetRecord(true, _finalLives + 1);
            var _bestLifeDelta;
            
            if (bestLifeDelta[1] >= bestLifeDelta[2])
                _bestLifeDelta = bestLifeDelta[1];
            else
                _bestLifeDelta = bestLifeDelta[2];
            
            if (_bestLifeDelta != -99)
                scrSetDetail(1, _bestLifeDelta);
            
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o29_Game)
        {
            for (var p = 1; p <= 2; p++)
            {
                bestScores[p][1] = scrReadReal("p" + string(p) + "_best_1", NUM_START_LIVES);
                
                for (var i = 2; i <= 11; i++)
                    bestScores[p][i] = scrReadReal("p" + string(p) + "_best_" + string(i), 0);
                
                highestLevel[p] = scrReadReal("p" + string(p) + "_highestLevel", 1);
                finalLives[p] = scrReadReal("p" + string(p) + "_finalLives", 0);
                bestLifeDelta[p] = scrReadReal("p" + string(p) + "_bestLifeDelta", -99);
            }
            
            saveStatus = scrReadReal("p" + string(global.numPlayers) + "_saveStatus", 0);
        }
    }
    
    return false;
}
