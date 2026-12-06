function scr03_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o03_Mas)
        {
            if (currStage > highestStage)
                highestStage = currStage;
            
            scrWriteReal("highestStage", highestStage);
            
            if (global.g03_bonus > mostCoffees)
                mostCoffees = global.g03_bonus;
            
            scrWriteReal("mostCoffees", mostCoffees);
            scrWriteReal("totalFuelUse", global.g03_totalFuelUse);
            scrWriteReal("totalCrashes", global.g03_totalCrashes);
            scrWriteReal("highestShipCount", global.g03_highestShipCount);
            scrSetRecord(false, stageName[highestStage]);
            scrSetRecord(true, string(mostCoffees) + "/40");
            scrSetDetail(1, floor(global.g03_totalFuelUse / 10));
            scrSetDetail(2, global.g03_totalCrashes);
            scrSetDetail(3, global.g03_highestShipCount);
            scrSetGoal(global.GOLD_WIN, 50);
            scrSetGoal(global.CHERRY_WIN, 40);
            scrSetGoal(global.GARDEN_WIN, global.g03_gardenThresh);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o03_Mas)
        {
            highestStage = scrReadReal("highestStage", 0);
            mostCoffees = scrReadReal("mostCoffees", 0);
            global.g03_totalFuelUse = scrReadReal("totalFuelUse", 0);
            global.g03_totalCrashes = scrReadReal("totalCrashes", 0);
            global.g03_highestShipCount = scrReadReal("highestShipCount", 3);
            return false;
        }
    }
}
