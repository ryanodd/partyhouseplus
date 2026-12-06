function scr05_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o05_Game)
        {
            if (turn > highestRound)
                highestRound = turn;
            
            scrWriteReal("highestRound", highestRound);
            
            if (finalScore > highScore)
                highScore = finalScore;
            
            scrWriteReal("highScore", highScore);
            
            if (leftoverPieces > mostLeftoverPieces)
                mostLeftoverPieces = leftoverPieces;
            
            scrWriteReal("mostLeftoverPieces", mostLeftoverPieces);
            scrWriteReal("mostVillagers", mostVillagers);
            scrWriteReal("bestTime", bestTime);
            scrWriteReal("totalKills", totalKills);
            scrWriteReal("totalPieces", totalPieces);
            
            if (totalPieces != 0)
                var killPieceRatio = totalKills / totalPieces;
            else
                var killPieceRatio = 0;
            
            scrSetRecord(false, highestRound);
            scrSetRecord(true, highScore);
            scrSetDetail(1, mostVillagers);
            
            if (mostLeftoverPieces > 0)
                scrSetDetail(2, mostLeftoverPieces);
            
            scrSetGoal(global.GOLD_WIN, ROUND_NUM);
            scrSetGoal(global.CHERRY_WIN, SCORE_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o05_Game)
        {
            highestRound = scrReadReal("highestRound", 0);
            highScore = scrReadReal("highScore", 0);
            mostLeftoverPieces = scrReadReal("mostLeftoverPieces", 0);
            mostVillagers = scrReadReal("mostVillagers", 2);
            totalKills = scrReadReal("totalKills", 0);
            totalPieces = scrReadReal("totalPieces", 0);
            bestTime = scrReadReal("bestTime", 999999);
        }
    }
    
    return false;
}
