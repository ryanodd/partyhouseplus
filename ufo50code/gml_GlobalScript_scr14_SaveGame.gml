function scr14_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o14_Game)
        {
            if (gameWinner != -1)
            {
                if (ai[gameWinner] == false)
                {
                    if (cash[gameWinner] > highScore)
                        highScore = cash[gameWinner];
                    
                    scrWriteReal("highScore", highScore);
                }
                
                var place;
                
                if (ai[gameWinner] == false)
                    place = 1;
                else if ((cash[0] > cash[1] || cash[0] > cash[2]) && ai[0] == false)
                    place = 2;
                else if ((cash[1] > cash[0] || cash[1] > cash[2]) && ai[1] == false)
                    place = 2;
                else if ((cash[2] > cash[0] || cash[2] > cash[1]) && ai[2] == false)
                    place = 2;
                else
                    place = 3;
                
                if (place < highPlace)
                    highPlace = place;
                
                scrWriteReal("highPlace", highPlace);
            }
            
            scrWriteReal("biggestWin", biggestWin);
            scrWriteReal("biggestLoss", biggestLoss);
            
            if (highPlace >= 1 && highPlace <= 3)
                scrSetRecord(false, highPlace);
            else
                scrSetRecord(false, "-");
            
            scrSetRecord(true, highScore);
            scrSetDetail(1, biggestWin);
            scrSetDetail(2, biggestLoss);
            scrSetGoal(global.GOLD_WIN, DEFAULT_NUM_ROUNDS);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o14_Game)
        {
            highScore = scrReadReal("highScore", 0);
            highPlace = scrReadReal("highPlace", 4);
            biggestWin = scrReadReal("biggestWin", 0);
            biggestLoss = scrReadReal("biggestLoss", 0);
            hasGold = scrReadWinStatus(global.GOLD_WIN);
        }
    }
}
