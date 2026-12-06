function scr09_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o09__Game)
        {
            if (numPlayers == 1)
                scrWriteReal("waveBest", waveBest);
            else
                scrWriteReal("waveBest2P", waveBest2P);
            
            if (currLevel > levelBest)
                levelBest = currLevel;
            
            scrWriteReal("levelBest", levelBest);
            
            if (numPlayers == 1)
            {
                if (p1_cash_win > cashBest)
                    cashBest = p1_cash_win;
                
                scrWriteReal("cashBest", cashBest);
            }
            
            scrSetRecord(false, levelBest);
            
            if (numPlayers == 1 && stageEnd && sector == 33)
                scrSetRecord(true, cashBest);
            
            scrSetDetail(1, waveBest);
            scrSetDetail(2, waveBest2P);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o09__Game)
        {
            waveBest = scrReadReal("waveBest", 0);
            waveBest2P = scrReadReal("waveBest2P", 0);
            cashBest = scrReadReal("cashBest", 0);
            levelBest = scrReadReal("levelBest", 1);
        }
    }
    
    return false;
}
