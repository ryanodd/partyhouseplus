function scr48_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o48_Game)
        {
            if (parts > mostMapParts)
            {
                mostMapParts = parts;
                scrWriteReal("mostMapParts", mostMapParts);
            }
            
            scrSetRecord(false, string(mostMapParts) + "/" + string(PARTS_NEEDED));
            
            if (parts >= PARTS_NEEDED && state == STATE_ENDING)
            {
                if (timer < bestTime)
                {
                    bestTime = timer;
                    scrWriteReal("bestTime", bestTime);
                }
                
                var seconds = true_round(bestTime / 60);
                var minutes = floor(seconds / 60);
                var hours = floor(minutes / 60);
                minutes -= (hours * 60);
                seconds -= (minutes * 60);
                seconds -= (hours * 60 * 60);
                var str = string(hours) + ":";
                
                if (minutes < 10)
                    str += "0";
                
                str += (string(minutes) + ":");
                
                if (seconds < 10)
                    str += "0";
                
                str += string(seconds);
                scrSetRecord(true, str);
            }
            
            var numItemsFound = 0;
            
            for (var i = 0; i < NUM_ITEMS; i++)
            {
                if (itemsFound[i])
                    numItemsFound++;
            }
            
            if (numItemsFound > mostItemsFound)
            {
                mostItemsFound = numItemsFound;
                scrWriteReal("mostItemsFound", mostItemsFound);
            }
            
            if (energyFound > mostEnergyFound)
            {
                mostEnergyFound = energyFound;
                scrWriteReal("mostEnergyFound", mostEnergyFound);
            }
            
            scrSetDetail(1, string(mostItemsFound) + "/" + string(NUM_ITEMS));
            scrSetDetail(2, string(mostEnergyFound) + "/" + string(MAX_HP_UPGRADES - 3));
            scrSetGoal(global.GOLD_WIN, PARTS_NEEDED);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL / 3600);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o48_Game)
        {
            mostMapParts = scrReadReal("mostMapParts", 0);
            bestTime = scrReadReal("bestTime", 9999999);
            mostItemsFound = scrReadReal("mostItemsFound", 0);
            mostEnergyFound = scrReadReal("mostEnergyFound", 0);
        }
    }
    
    return false;
}
