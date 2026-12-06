function scr21_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o21_Game)
        {
            scrWriteReal("signIndex", signIndex);
            
            if (percent > highestPercent)
                highestPercent = percent;
            
            scrWriteReal("highestPercent", highestPercent);
            var currPuffins = 0;
            
            with (o21_Waldorf)
                currPuffins = puffinsReleased;
            
            if (currPuffins > mostPuffins)
                mostPuffins = currPuffins;
            
            scrWriteReal("mostPuffins", mostPuffins);
            var currChests = 0;
            
            with (o21_Waldorf)
                currChests = chestsOpened;
            
            if (currChests > mostChests)
                mostChests = currChests;
            
            scrWriteReal("mostChests", mostChests);
            
            if (percent >= 100)
            {
                if (shells > highestShells)
                    highestShells = shells;
                
                scrWriteReal("highestShells", highestShells);
            }
            
            scrWriteReal("signCount", signCount);
            scrSetRecord(false, highestPercent);
            
            if (percent >= 100)
                scrSetRecord(true, highestShells);
            
            scrSetDetail(1, string(signCount) + "/" + string(NUM_SIGNS));
            scrSetDetail(2, string(mostPuffins) + "/6");
            scrSetDetail(3, string(mostChests) + "/3");
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_TARGET);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o21_Game)
        {
            highestPercent = scrReadReal("highestPercent", 0);
            highestShells = scrReadReal("highestShells", 0);
            signIndex = scrReadReal("signIndex", 0);
            mostPuffins = scrReadReal("mostPuffins", 0);
            mostChests = scrReadReal("mostChests", 0);
            signCount = scrReadReal("signCount", 0);
        }
    }
    
    return false;
}
