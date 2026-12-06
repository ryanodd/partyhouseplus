function scr22_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o22_Game)
        {
            var numCharsUsed = 0;
            var numCharsWon = 0;
            
            for (var i = 0; i < 6; i++)
            {
                scrWriteReal("charsUsed" + string(i), charsUsed[i]);
                
                if (charsUsed[i])
                    numCharsUsed++;
                
                scrWriteReal("charsWon" + string(i), charsWon[i]);
                
                if (charsWon[i])
                    numCharsWon++;
            }
            
            if (numCharsUsed > mostCharsUsed)
                mostCharsUsed = numCharsUsed;
            
            scrWriteReal("mostCharsUsed", mostCharsUsed);
            
            if (numCharsWon > mostCharsWon)
                mostCharsWon = numCharsWon;
            
            scrWriteReal("mostCharsWon", mostCharsWon);
            var numCharsDefeated = 0;
            
            for (var i = 0; i < 6; i++)
            {
                if (charsDefeated[i])
                    numCharsDefeated++;
            }
            
            if (numCharsDefeated > mostCharsDefeated)
                mostCharsDefeated = numCharsDefeated;
            
            scrWriteReal("mostCharsDefeated", mostCharsDefeated);
            
            if (numPlayers == 1 && numCharsDefeated >= 5 && continuesUsed < leastContinuesUsed)
                leastContinuesUsed = continuesUsed;
            
            if (numPlayers == 4 && numCharsDefeated >= 4 && continuesUsed < leastContinuesUsed)
                leastContinuesUsed = continuesUsed;
            
            scrWriteReal("leastContinuesUsed", leastContinuesUsed);
            scrSetRecord(false, mostCharsDefeated);
            
            if (leastContinuesUsed == 9999)
                scrSetRecord(true, "-");
            else
                scrSetRecord(true, min(99, leastContinuesUsed));
            
            scrSetDetail(1, string(mostCharsUsed) + "/6");
            scrSetDetail(2, string(mostCharsWon) + "/6");
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 2)
    {
        scrWriteReal("scoregoal", global.g22_scoreGoal);
        scrWriteReal("timeactive", global.g22_timeActive);
        scrWriteReal("timelimit", global.g22_timeLimit);
        scrWriteReal("enforcerules", global.g22_enforceRules);
        scrWriteReal("speed", global.g22_speed);
        scrWriteReal("weaponTap", global.g22_weaponTap);
        return true;
    }
    else if (arg0 == 1)
    {
        with (o22_Game)
        {
            for (var i = 0; i < 6; i++)
            {
                charsUsed[i] = scrReadReal("charsUsed" + string(i), false);
                charsWon[i] = scrReadReal("charsWon" + string(i), false);
            }
            
            mostCharsUsed = scrReadReal("mostCharsUsed", 0);
            mostCharsWon = scrReadReal("mostCharsWon", 0);
            mostCharsDefeated = scrReadReal("mostCharsDefeated", 0);
            leastContinuesUsed = scrReadReal("leastContinuesUsed", 9999);
            leastPointsLost = scrReadReal("leastPointsLost", 9999);
        }
    }
}
