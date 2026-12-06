function scr26_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o26__Game)
        {
            if (desserts > mostDesserts)
                mostDesserts = desserts;
            
            scrWriteReal("mostDesserts", mostDesserts);
            
            if (max(highscoreEntry[0], highscoreEntry[1]) > bestScore)
                bestScore = max(highscoreEntry[0], highscoreEntry[1]);
            
            scrWriteReal("bestScore", bestScore);
            
            if (((100 * world) + level) > ((100 * highestWorld) + highestLevel))
            {
                highestWorld = world;
                highestLevel = level;
            }
            
            scrWriteReal("highestWorld", highestWorld);
            scrWriteReal("highestLevel", highestLevel);
            scrSetRecord(false, string(highestWorld + 1) + "-" + string(highestLevel + 1));
            scrSetRecord(true, bestScore);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, cherryGoal);
            scrSetGoal(global.GARDEN_WIN, -1);
            scrSetDetail(1, mostDesserts);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o26__Game)
        {
            mostDesserts = scrReadReal("mostDesserts", 0);
            bestScore = scrReadReal("bestScore", 0);
            highestWorld = scrReadReal("highestWorld", 0);
            highestLevel = scrReadReal("highestLevel", 0);
        }
    }
    
    return false;
}
