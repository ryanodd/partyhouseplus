function scr31_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o31_Mas)
        {
            if ((global.g31_level + 1) >= global.g31_furthestStage)
            {
                global.g31_furthestStage = global.g31_level + 1;
                scrWriteReal("furthestStage", global.g31_furthestStage);
            }
            
            if (state != STATE_GAME_OVER && arg0 != 99)
            {
                if (global.g31_deathcount <= global.g31_fewestDeaths)
                {
                    global.g31_fewestDeaths = global.g31_deathcount;
                    scrWriteReal("fewestDeaths", global.g31_fewestDeaths);
                }
            }
            
            if (global.g31_ticketsFound >= global.g31_mostTicketsFound)
            {
                global.g31_mostTicketsFound = global.g31_ticketsFound;
                scrWriteReal("ticketsFound", global.g31_mostTicketsFound);
            }
            
            scrWriteReal("power1", global.g31_power1);
            scrWriteReal("power2", global.g31_power2);
            scrWriteReal("power3", global.g31_power3);
            scrWriteReal("power4", global.g31_power4);
            scrWriteReal("power5", global.g31_power5);
            var favePower = 0;
            var highestPowerUsage = 0;
            
            for (var i = 0; i < 5; i++)
            {
                if (global.g31_power1 >= highestPowerUsage)
                {
                    favePower = 0;
                    highestPowerUsage = global.g31_power1;
                }
                
                if (global.g31_power2 >= highestPowerUsage)
                {
                    favePower = 1;
                    highestPowerUsage = global.g31_power2;
                }
                
                if (global.g31_power3 >= highestPowerUsage)
                {
                    favePower = 2;
                    highestPowerUsage = global.g31_power3;
                }
                
                if (global.g31_power4 >= highestPowerUsage)
                {
                    favePower = 3;
                    highestPowerUsage = global.g31_power4;
                }
                
                if (global.g31_power5 >= highestPowerUsage)
                {
                    favePower = 4;
                    highestPowerUsage = global.g31_power5;
                }
            }
            
            scrSetRecord(false, global.g31_furthestStage);
            scrSetRecord(true, global.g31_fewestDeaths);
            
            if (global.g31_mostTicketsFound < 9)
                scrSetDetail(1, global.g31_mostTicketsFound);
            else
                scrSetDetail(1, string(global.g31_mostTicketsFound) + "/9");
            
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o31_Mas)
        {
            global.g31_furthestStage = scrReadReal("furthestStage", 1);
            global.g31_fewestDeaths = scrReadReal("fewestDeaths", 99);
            global.g31_mostTicketsFound = scrReadReal("ticketsFound", 0);
            global.g31_power1 = scrReadReal("power1", 0);
            global.g31_power2 = scrReadReal("power2", 0);
            global.g31_power3 = scrReadReal("power3", 0);
            global.g31_power4 = scrReadReal("power4", 0);
            global.g31_power5 = scrReadReal("power5", 0);
        }
    }
    
    return false;
}
