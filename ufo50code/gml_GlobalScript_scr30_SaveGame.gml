function scr30_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o30_Game)
        {
            if (lvl > highestLevel)
            {
                highestLevel = lvl;
                scrWriteReal("highestLevel", highestLevel);
            }
            
            if (lvl > LAST_LEVEL && money > mostMoney)
            {
                mostMoney = money;
                scrWriteReal("mostMoney", mostMoney);
            }
            
            if (upgrades > mostUpgrades)
            {
                mostUpgrades = upgrades;
                scrWriteReal("mostUpgrades", mostUpgrades);
            }
            
            if (kills > mostKills)
            {
                mostKills = kills;
                scrWriteReal("mostKills", mostKills);
            }
            
            scrSetRecord(false, highestLevel);
            scrSetRecord(true, mostMoney);
            scrSetDetail(1, string(mostUpgrades) + "/" + string(NUM_UPGRADES));
            scrSetDetail(2, mostKills);
            scrSetGoal(global.GOLD_WIN, LAST_LEVEL);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o30_Game)
        {
            highestLevel = scrReadReal("highestLevel", 0);
            mostMoney = scrReadReal("mostMoney", 0);
            mostUpgrades = scrReadReal("mostUpgrades", 0);
            mostKills = scrReadReal("mostKills", 0);
        }
    }
    
    return false;
}
