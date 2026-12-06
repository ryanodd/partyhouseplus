function scr33_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o33_Game)
        {
            if (midScenario)
            {
                midScenario = false;
                scenarioFails++;
                scrWriteReal("scenarioFails", scenarioFails);
                scrSetDetail(1, scenarioFails);
            }
            
            scrSetGoal(global.GOLD_WIN, NUM_LEVELS);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
        }
    }
    else if (arg0 == 0)
    {
        with (o33_Game)
        {
            if (lvl > highestLevel)
            {
                highestLevel = lvl;
                scrWriteReal("highestLevel", highestLevel);
            }
            
            scrWriteReal("midStreak", midStreak);
            scrWriteReal("currStreak", currStreak);
            
            if (currStreak > bestStreak)
            {
                bestStreak = currStreak;
                scrWriteReal("bestStreak", bestStreak);
            }
            
            scrSetRecord(false, highestLevel);
            scrSetRecord(true, bestStreak);
            scrWriteReal("scenarioFails", scenarioFails);
            var mostUnitPicks = 0;
            var mostPickedUnit = 1;
            
            for (var i = 1; i <= UC_NUM_UNITS; i++)
            {
                scrWriteReal("unitPicks" + string(i), unitPicks[i]);
                
                if (unitPicks[i] > mostUnitPicks)
                {
                    mostUnitPicks = unitPicks[i];
                    mostPickedUnit = i;
                }
            }
            
            var mostUpgradePicks = 0;
            var mostPickedUpgrade = 1;
            
            for (var i = 0; i < NUM_UPGRADES; i++)
            {
                scrWriteReal("upgradePicks" + string(i), upgradePicks[i]);
                
                if (upgradePicks[i] > mostUpgradePicks)
                {
                    mostUpgradePicks = upgradePicks[i];
                    mostPickedUpgrade = i;
                }
            }
            
            scrSetDetail(1, scenarioFails);
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o33_Game)
        {
            newGameCreated = scrReadNewGameStatus();
            highestLevel = scrReadReal("highestLevel", 1);
            bestStreak = scrReadReal("bestStreak", 0);
            currStreak = scrReadReal("currStreak", 0);
            midStreak = scrReadReal("midStreak", 0);
            
            if (midStreak)
                currStreak = 0;
            
            scenarioFails = scrReadReal("scenarioFails", 0);
            
            for (var i = 1; i <= UC_NUM_UNITS; i++)
                unitPicks[i] = scrReadReal("unitPicks" + string(i), 0);
            
            for (var i = 0; i < NUM_UPGRADES; i++)
                upgradePicks[i] = scrReadReal("upgradePicks" + string(i), 0);
        }
        
        return true;
    }
    
    return false;
}
