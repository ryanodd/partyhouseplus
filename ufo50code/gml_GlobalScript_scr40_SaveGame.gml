function scr40_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o40_Mas)
        {
            if (arg0 == 0)
            {
                scrWriteReal("eggWinRecord", o40_Mas.eggWinRecord);
                scrSetRecord(false, -1);
                scrSetRecord(true, o40_Mas.eggWinRecord);
            }
            
            var totalRoomsVisited = 0;
            
            for (var i = 0; i < 8; i++)
            {
                for (var j = 0; j < 9; j++)
                {
                    if (o40_Mas.roomsVisited[i][j])
                    {
                        totalRoomsVisited++;
                        scrWriteReal("roomsVisited_" + string(i) + "_" + string(j), true);
                    }
                    else
                    {
                        scrWriteReal("roomsVisited_" + string(i) + "_" + string(j), false);
                    }
                }
            }
            
            scrSetDetail(1, totalRoomsVisited);
            var totalItemsFound = 0;
            
            for (var i = 0; i < 10; i++)
            {
                if (o40_Mas.itemsFound[i])
                {
                    totalItemsFound++;
                    scrWriteReal("itemsFound_" + string(i), true);
                }
            }
            
            scrSetDetail(2, totalItemsFound);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o40_Mas)
        {
            eggWinRecord = scrReadReal("eggWinRecord", 0);
            
            for (var i = 0; i < 8; i++)
            {
                for (var j = 0; j < 9; j++)
                    roomsVisited[i][j] = scrReadReal("roomsVisited_" + string(i) + "_" + string(j), false);
            }
            
            roomsVisited[4][3] = true;
            
            for (var i = 0; i < 10; i++)
                itemsFound[i] = scrReadReal("itemsFound_" + string(i), false);
        }
    }
    
    return false;
}
