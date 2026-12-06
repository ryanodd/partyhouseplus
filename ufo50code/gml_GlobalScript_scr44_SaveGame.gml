function scr44_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o44__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o44__Game)
        {
            var levelsClear = 0;
            var levelsPerfect = 0;
            var totalDamage = 0;
            
            for (var i = 1; i < 11; i++)
            {
                scrWriteReal("level" + string(i), level[i]);
                scrWriteReal("levelDamage" + string(i), levelDamage[i]);
                
                if (level[i] == 1)
                {
                    levelsClear++;
                    totalDamage += levelDamage[i];
                }
                else if (level[i] == 2)
                {
                    levelsClear++;
                    levelsPerfect++;
                }
            }
            
            scrWriteReal("mostCavemen", mostCavemen);
            scrWriteReal("mostChickens", mostChickens);
            scrWriteReal("mostUpgradeSpending", mostUpgradeSpending);
            scrSetRecord(false, levelsClear);
            scrSetRecord(true, levelsPerfect);
            scrSetDetail(1, totalDamage);
            scrSetDetail(2, mostCavemen);
            scrSetDetail(3, mostChickens);
            scrSetDetail(4, mostUpgradeSpending);
        }
        
        return true;
    }
    else
    {
        with (o44__Game)
        {
            for (var i = 1; i <= 10; i++)
                level[i] = scrReadReal("level" + string(i), 0);
            
            for (var i = 1; i <= 10; i++)
                levelDamage[i] = scrReadReal("levelDamage" + string(i), 9999);
            
            mostCavemen = scrReadReal("mostCavemen", 0);
            mostChickens = scrReadReal("mostChickens", 0);
            mostUpgradeSpending = scrReadReal("mostUpgradeSpending", 0);
            saveStatus = scrReadSaveStatus();
        }
    }
    
    return false;
}
