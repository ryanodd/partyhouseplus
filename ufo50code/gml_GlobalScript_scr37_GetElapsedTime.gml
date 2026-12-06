function scr37_GetElapsedTime()
{
    if (inRecordOrPlayback())
        exit;
    
    if (global.cheatedNoLoad)
        exit;
    
    var milsNew;
    
    if (global.timeStampIncremental != -1)
    {
        milsNew = scrCurrentTime() - global.timeStampIncremental;
        global.timeSumIncremental += milsNew;
    }
    
    if (global.timeSumIncremental > 0)
    {
        timeElapsed = global.timeSumIncremental;
        global.timeStampIncremental = scrCurrentTime();
        global.timeSumIncremental = 0;
        trace("PQ TIME DIFF", milsNew, "SUM", timeElapsed);
        
        if (o37_Game.shopBought[1] == 1)
            createTime = 1.5;
        else
            createTime = 2;
        
        createTime -= (o37_Game.prest1 * 0.2);
        dropsCreatedPerPlant = floor(timeElapsed / 1000 / createTime);
        newDrops = dropsCreatedPerPlant * plants;
        
        if ((drops + newDrops) > dropsMax)
            newDrops = dropsMax - drops;
        
        numBenches = 0;
        
        for (i = 0; i < 6; i++)
        {
            if (benches[i] == 2)
                numBenches += 1;
        }
        
        if (o37_Game.shopBought[3] == 1)
            createTime = 60;
        else
            createTime = 120;
        
        createTime -= (o37_Game.prest1 * 6);
        ingotsCreatedPerBench = floor(timeElapsed / 1000 / createTime);
        newIngots = ingotsCreatedPerBench * numBenches;
        
        if ((ingots + newIngots) > ingotsMax)
            newIngots = ingotsMax - ingots;
        
        if (shack == 1)
        {
            createTime = 300;
            createTime -= (o37_Game.prest1 * 30);
            newMeat = floor(timeElapsed / 1000 / createTime);
            meatRemainder = (timeElapsed / 1000) - (newMeat * createTime);
            meatRemainder = round(meatRemainder);
        }
        
        createTime = 60;
        createTime -= (o37_Game.prest1 * 6);
        scienceCreatedPerLabRat = floor(timeElapsed / 1000 / createTime);
        newScience = scienceCreatedPerLabRat * labrats;
        
        if ((science + newScience) > scienceMax)
            newScience = scienceMax - science;
        
        if (spider == 1)
        {
            createTime = 120;
            
            if (o37_Game.friends < 0)
                o37_Game.friends = 0;
            
            createTime = ceil(createTime / (o37_Game.friends + 1));
            createTime -= (o37_Game.prest1 * 2);
            newSilk = floor(timeElapsed / 1000 / createTime);
            
            if ((silk + newSilk) > silkMax)
                newSilk = silkMax - silk;
        }
    }
    
    drops += newDrops;
    ingots += newIngots;
    science += newScience;
    silk += newSilk;
}
