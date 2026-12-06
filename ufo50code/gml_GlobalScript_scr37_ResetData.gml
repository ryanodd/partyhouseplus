function scr37_ResetData()
{
    gold = 0;
    scrRandomize(39);
    dunLoc[0] = 0;
    dunLoc[1] = 1;
    dunLoc[2] = 2;
    dunLoc[3] = 3;
    dunLoc[4] = 4;
    dunLoc[5] = 5;
    dunLoc[6] = 6;
    
    for (i = 0; i < 999; i++)
    {
        n = rand(0, 6);
        m = rand(0, 6);
        k = dunLoc[n];
        dunLoc[n] = dunLoc[m];
        dunLoc[m] = k;
    }
    
    if (currRun > 0)
    {
        if (obsA == 1)
            obsA = 0;
        else
            obsA = 1;
        
        if (obsB == 1)
            obsB = 0;
        else
            obsB = 1;
        
        obsC = rand(0, 2);
    }
    else
    {
        obsA = rand(0, 1);
        
        if (obsA == 1)
            obsB = 0;
        else
            obsB = 1;
        
        obsC = rand(0, 2);
    }
    
    nozzloLoc = 0;
    shop[0] = 0;
    shop[1] = 1;
    shop[2] = 2;
    shop[3] = 3;
    shop[4] = 4;
    shop[5] = 5;
    shop[6] = 6;
    
    for (i = 0; i < 999; i++)
    {
        n = rand(0, 6);
        m = rand(0, 6);
        k = shop[n];
        shop[n] = shop[m];
        shop[m] = k;
    }
    
    teleporter[0] = 0;
    teleporter[1] = 0;
    teleporter[2] = 0;
    teleporter[3] = 0;
    keyItem[0] = 1;
    keyItem[1] = 2;
    keyItem[2] = 3;
    keyItem[3] = 4;
    keyItem[4] = 0;
    keyItem[5] = 0;
    keyItem[6] = 0;
    keyItem[7] = 0;
    keyItem[8] = 0;
    
    for (i = 0; i < 999; i++)
    {
        n = rand(0, 2);
        m = rand(0, 2);
        k = keyItem[n];
        keyItem[n] = keyItem[m];
        keyItem[m] = k;
    }
    
    for (i = 0; i < 999; i++)
    {
        n = rand(3, 8);
        m = rand(3, 8);
        k = keyItem[n];
        keyItem[n] = keyItem[m];
        keyItem[m] = k;
    }
    
    drops = 0;
    ingots = 0;
    tokens = 0;
    meat = 0;
    science = 0;
    silk = 0;
    gear = 0;
    shipPart1 = 0;
    shipPart2 = 0;
    shipPart3 = 0;
    shipFuel = 0;
    gun = 0;
    ufo = 0;
    dropsMaxBase = 2500;
    ingotsMaxBase = 250;
    meatMaxBase = 5;
    scienceMaxBase = 300;
    silkMaxBase = 50;
    dropsMax = dropsMaxBase;
    ingotsMax = ingotsMaxBase;
    meatMax = meatMaxBase;
    scienceMax = scienceMaxBase;
    silkMax = silkMaxBase;
    
    if (global.cheatID == 1)
    {
        meat = 10;
        meatMaxBase = 10;
        meatMax = 10;
    }
    
    tDrops = 0;
    tIngots = 0;
    tMeat = 0;
    tScience = 0;
    tSilk = 0;
    tGear = 0;
    tShipPart1 = 0;
    tShipPart2 = 0;
    tShipPart3 = 0;
    tSpider = 0;
    tLetter = 0;
    tGold = 0;
    tGun = 0;
    meatTime = 0;
    tTokens = 0;
    sel = 0;
    lastBought = -1;
    shopItemsMax = 6;
    shopItems[0] = scrString("metal_yoyo");
    shopItems[1] = scrString("fertilizer");
    shopItems[2] = scrString("big_silos");
    shopItems[3] = scrString("stamin_pill");
    shopItems[4] = scrString("wizard_yoyo");
    shopItems[5] = scrString("ship_fuel");
    
    for (i = 0; i < shopItemsMax; i++)
        shopBought[i] = 0;
    
    reset = false;
    plants = 0;
    shack = 0;
    shackMeat = 0;
    meatRemainder = 0;
    meatAlarm = 0;
    house1 = 0;
    house2 = 0;
    friends = 0;
    silo1 = 0;
    silo2 = 0;
    benches[0] = 0;
    benches[1] = 0;
    benches[2] = 0;
    benches[3] = 0;
    benches[4] = 0;
    benches[5] = 0;
    labrats = 0;
    spider = 0;
}
