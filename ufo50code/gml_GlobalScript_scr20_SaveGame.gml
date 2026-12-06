function scr20_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o20_Game)
        {
            scrSetGoal(global.GOLD_WIN, GOLD_GOAL);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
            var totalUsedCards = 0;
            
            for (var i = 0; i < NUM_CARDS; i++)
            {
                if (cardUsed[i])
                {
                    scrWriteReal("cardUsed_" + string(i), true);
                    totalUsedCards++;
                }
            }
            
            scrSetDetail(1, string(totalUsedCards) + "/" + string(NUM_CARDS));
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o20_Game)
        {
            if (numPlayers == 1)
            {
                scrWriteReal("prevPurplePower", prevEnemyPowers[PURPLE]);
                scrWriteReal("prevOrangePower", prevEnemyPowers[ORANGE]);
                scrWriteReal("prevBluePower", prevEnemyPowers[BLUE]);
                scrWriteString("prevCard1", prevLevel2Card[0]);
                scrWriteString("prevCard2", prevLevel2Card[1]);
                scrWriteString("prevCard3", prevLevel2Card[2]);
                scrWriteReal("job", job);
                scrWriteReal("midJob", midJob);
            }
            else
            {
                midJob = false;
                job = 0;
                prevEnemyPowers[PURPLE] = 0;
                prevEnemyPowers[ORANGE] = 0;
                prevEnemyPowers[BLUE] = 0;
                prevLevel2Card[0] = "";
                prevLevel2Card[1] = "";
                prevLevel2Card[2] = "";
            }
            
            scrWriteReal("hasUpgraded", hasUpgraded);
            
            if (points[0] > mostKills)
                mostKills = points[0];
            
            scrWriteReal("mostKills", mostKills);
            
            if (endCondition == 1)
            {
                if (job > longestStreak)
                    longestStreak = job;
                
                scrWriteReal("longestStreak", longestStreak);
            }
            
            if (longestStreak < 999)
            {
                scrSetRecord(false, longestStreak);
                scrSetRecord(true, longestStreak);
            }
            else
            {
                scrSetRecord(false, "1K+");
                scrSetRecord(true, "1K+");
            }
            
            var totalUsedCards = 0;
            
            for (var i = 0; i < NUM_CARDS; i++)
            {
                if (cardUsed[i])
                {
                    scrWriteReal("cardUsed_" + string(i), true);
                    totalUsedCards++;
                }
            }
            
            scrSetDetail(1, string(totalUsedCards) + "/" + string(NUM_CARDS));
        }
        
        return true;
    }
    else if (arg0 == 1)
    {
        with (o20_Game)
        {
            prevEnemyPowers[PURPLE] = scrReadReal("prevPurplePower", 0);
            prevEnemyPowers[ORANGE] = scrReadReal("prevOrangePower", 0);
            prevEnemyPowers[BLUE] = scrReadReal("prevBluePower", 0);
            prevLevel2Card[0] = scrReadString("prevCard1", "");
            prevLevel2Card[1] = scrReadString("prevCard2", "");
            prevLevel2Card[2] = scrReadString("prevCard3", "");
            job = scrReadReal("job", 0);
            longestStreak = scrReadReal("longestStreak", 0);
            mostKills = scrReadReal("mostKills", 0);
            midJob = scrReadReal("midJob", 0);
            hasUpgraded = scrReadReal("hasUpgraded", false);
            
            if (midJob)
            {
                midJob = false;
                job = 0;
                prevEnemyPowers[PURPLE] = 0;
                prevEnemyPowers[ORANGE] = 0;
                prevEnemyPowers[BLUE] = 0;
                prevLevel2Card[0] = "";
                prevLevel2Card[1] = "";
                prevLevel2Card[2] = "";
            }
            
            for (var i = 0; i < NUM_CARDS; i++)
                cardUsed[i] = scrReadReal("cardUsed_" + string(i), false);
        }
    }
    
    return false;
}
