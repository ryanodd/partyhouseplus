function scr01_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o01_Game)
        {
            if (keysFound > mostKeysFound)
                mostKeysFound = keysFound;
            
            scrWriteReal("mostKeysFound", mostKeysFound);
            
            if (state == 4)
            {
                var unitsSacrificed = 99 - numLives - 1;
                
                if (unitsSacrificed < leastLivesSacrificed)
                    leastLivesSacrificed = unitsSacrificed;
            }
            
            var buttonsHit = yellow + blue + green;
            
            if (buttonsHit > mostButtonsHit)
                mostButtonsHit = buttonsHit;
            
            scrWriteReal("mostButtonsHit", mostButtonsHit);
            
            if (doorsUnlocked > mostDoorsUnlocked)
                mostDoorsUnlocked = doorsUnlocked;
            
            scrWriteReal("mostDoorsUnlocked", mostDoorsUnlocked);
            
            if (arg0 == 0)
            {
                if (numLives < 0)
                    scrSetRecord(false, 99);
                
                scrSetRecord(true, leastLivesSacrificed);
            }
            
            scrSetDetail(1, string(mostDoorsUnlocked) + "/14");
            scrSetDetail(2, string(mostButtonsHit) + "/3");
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o01_Game)
        {
            mostKeysFound = scrReadReal("mostKeysFound", 0);
            leastLivesSacrificed = scrReadReal("leastLivesSacrificed", 100);
            mostButtonsHit = scrReadReal("mostButtonsHit", 0);
            mostDoorsUnlocked = scrReadReal("mostDoorsUnlocked", 0);
        }
    }
    
    return false;
}
