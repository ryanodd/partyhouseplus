function scr15_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o15_Game)
        {
            var showSaveIcon = false;
            
            if (currHighPoint > highPoint)
            {
                highPoint = currHighPoint;
                scrWriteReal("highPoint", highPoint);
            }
            
            if (currHighFloor > highFloor)
            {
                highFloor = currHighFloor;
                scrWriteReal("highFloor", highFloor);
                showSaveIcon = true;
            }
            
            if (moneyCollected > mostMoneyCollected)
            {
                mostMoneyCollected = moneyCollected;
                scrWriteReal("mostMoneyCollected", mostMoneyCollected);
            }
            
            var totalItemsEverBought = 0;
            
            for (var i = 0; i < NUM_UNIQUE_ITEMS; i++)
            {
                if (itemsEverBought[i])
                {
                    totalItemsEverBought++;
                    scrWriteReal("itemsEverBought_" + string(i), true);
                }
            }
            
            var totalKeys = o15_Game.key1 + o15_Game.key2 + o15_Game.key3;
            
            if (totalKeys > mostKeysCollected)
            {
                mostKeysCollected = totalKeys;
                scrWriteReal("mostKeysCollected", mostKeysCollected);
            }
            
            scrSetRecord(false, highFloor);
            scrSetRecord(true, highFloor);
            scrSetDetail(1, string(totalItemsEverBought) + "/" + string(NUM_UNIQUE_ITEMS));
            scrSetDetail(2, mostMoneyCollected);
            scrSetDetail(3, string(mostKeysCollected) + "/3");
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o15_Game)
        {
            highPoint = scrReadReal("highPoint", 0);
            currHighPoint = 0;
            highFloor = scrReadReal("highFloor", 0);
            currHighFloor = 0;
            newHighFloor = false;
            mostMoneyCollected = scrReadReal("mostMoneyCollected", 0);
            moneyCollected = 0;
            
            for (var i = 0; i < NUM_UNIQUE_ITEMS; i++)
                itemsEverBought[i] = scrReadReal("itemsEverBought_" + string(i), false);
            
            mostKeysCollected = scrReadReal("mostKeysCollected", 0);
        }
    }
}
