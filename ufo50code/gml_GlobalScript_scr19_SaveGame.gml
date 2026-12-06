function scr19_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o19_Mas)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o19_Mas)
        {
            scrWriteReal("level", global.g19_level);
            scrWriteReal("exp", global.g19_experience);
            scrWriteReal("cash", global.g19_cash);
            scrWriteReal("depth", global.g19_maxDepth);
            
            for (var i = 0; i < 6; i++)
                scrWriteReal("invEquip_" + string(i), global.g19_invEquip[i]);
            
            for (var i = 0; i < 8; i++)
                scrWriteReal("relicStock_" + string(i), global.g19_relicStock[i]);
            
            for (var i = 0; i < 12; i++)
                scrWriteReal("doorOpen_" + string(i), global.g19_doorOpen[i]);
            
            for (var i = 0; i < 100; i++)
            {
                scrWriteReal("chestOpen_" + string(i), global.g19_chestOpen[i]);
                scrWriteReal("invStock_" + string(i), global.g19_invStock[i]);
            }
            
            for (var i = 0; i < 3; i++)
                scrWriteReal("emblem_" + string(i), global.g19_emblem[i]);
            
            var numEmblems = 0;
            
            for (var i = 0; i < 3; i++)
            {
                if (global.g19_emblem[i])
                    numEmblems++;
            }
            
            scrSetRecord(false, global.g19_maxDepth);
            scrSetRecord(true, numEmblems);
            var numDoors = 0;
            
            for (var i = 0; i < 12; i++)
            {
                if (global.g19_doorOpen[i])
                    numDoors++;
            }
            
            var numChests = 0;
            
            for (var i = 0; i < 100; i++)
            {
                if (global.g19_chestOpen[i])
                    numChests++;
            }
            
            scrSetDetail(1, global.g19_level);
            scrSetDetail(2, numDoors);
            scrSetDetail(3, numChests);
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o19_Mas)
        {
            global.g19_level = scrReadReal("level", 1);
            global.g19_experience = scrReadReal("exp", 0);
            global.g19_cash = scrReadReal("cash", 500);
            global.g19_maxDepth = scrReadReal("depth", 0);
            
            for (var i = 0; i < 6; i++)
                global.g19_invEquip[i] = scrReadReal("invEquip_" + string(i), -1);
            
            for (var i = 0; i < 8; i++)
                global.g19_relicStock[i] = scrReadReal("relicStock_" + string(i), 0);
            
            for (var i = 0; i < 12; i++)
                global.g19_doorOpen[i] = scrReadReal("doorOpen_" + string(i), false);
            
            for (var i = 0; i < 100; i++)
            {
                global.g19_chestOpen[i] = scrReadReal("chestOpen_" + string(i), false);
                global.g19_invStock[i] = scrReadReal("invStock_" + string(i), 0);
            }
            
            for (var i = 0; i < 3; i++)
                global.g19_emblem[i] = scrReadReal("emblem_" + string(i), false);
            
            saveExists = scrReadSaveStatus();
        }
    }
    
    return false;
}
