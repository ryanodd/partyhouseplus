function scr43_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o43_Game)
        {
            var totalTrophies = 0;
            var totalUsed = 0;
            
            for (var i = 1; i <= 14; i++)
            {
                if (winners[i])
                    totalTrophies++;
                
                if (charsUsed[i])
                    totalUsed++;
                
                scrWriteReal("winner" + string(i), winners[i]);
                scrWriteReal("charsUsed" + string(i), charsUsed[i]);
            }
            
            if (game > highestGame)
                highestGame = game;
            
            scrWriteReal("highestGame", highestGame);
            
            if (game >= 7 && blowouts > mostBlowouts)
                mostBlowouts = blowouts;
            
            scrWriteReal("mostBlowouts", mostBlowouts);
            scrSetRecord(false, highestGame);
            scrSetRecord(true, mostBlowouts);
            scrSetDetail(1, string(totalUsed) + "/12");
            scrSetDetail(2, string(totalTrophies) + "/12");
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o43_Game)
        {
            for (var i = 1; i <= 14; i++)
            {
                winners[i] = scrReadReal("winner" + string(i), false);
                charsUsed[i] = scrReadReal("charsUsed" + string(i), false);
            }
            
            highestGame = scrReadReal("highestGame", 1);
            mostBlowouts = scrReadReal("mostBlowouts", 0);
            SPECIAL_COST = 2;
            POINT_GOAL = 15;
            MAX_BAGS = 4;
            TM_AI = 1;
            TM_JUMP_SYNC = 1;
        }
    }
    else
    {
        return false;
    }
}
