if (subState == 0)
{
    scrBGM(bgm30_shop);
    subState = 1;
    scrTransition(13, 32, 0, -1, true);
    selX = 0;
}
else if (subState == 1)
{
    if (!scrTransitionDone())
        exit;
    
    if (pressRight)
    {
        scrSfx(soundNaviA, 20);
        holdFlicker = 1;
        selX++;
        
        if (selX > 2)
            selX = 0;
        
        scrMessageSet("");
    }
    
    if (pressLeft)
    {
        scrSfx(soundNaviA, 20);
        holdFlicker = 1;
        selX--;
        
        if (selX < 0)
            selX = 2;
        
        scrMessageSet("");
    }
    
    if (fire2pressed)
    {
        if (selX == 0)
        {
            scrSfx(soundNaviB, 21);
            holdFlicker = 1;
            selX = -1;
            gearSelX = 0;
            gearSelY = 0;
            subState = 2;
        }
        
        if (selX == 1)
        {
            if (threatCount < MAX_THREATS && prize < MAX_PRIZE)
            {
                scrSfx(soundAddThreat, 30);
                holdFlicker = 1;
                prize += PRIZE_INCREASE;
                prizeDelta = PRIZE_INCREASE;
                
                if (prize > MAX_PRIZE)
                    prize = MAX_PRIZE;
                
                for (var i = 0; i < threatCount; i++)
                    threatBlink[i] = 0;
                
                var newThreat = ds_list_find_value(threatPool, 0);
                ds_list_delete(threatPool, 0);
                
                if (verify(newThreat))
                {
                    threat[threatCount][TYPE] = newThreat.type;
                    threat[threatCount][AMT] = newThreat.amt;
                    threatBlink[threatCount] = 48;
                    var str = scrString("added");
                    str = string_replace(str, "*", string(threat[threatCount][AMT]));
                    str = string_replace(str, "@", THREAT_NAMES[threat[threatCount][TYPE]]);
                    scrMessageSet(str);
                    threatCount++;
                }
            }
            else
            {
                scrSfx(soundNope, 30);
                holdFlicker = 1;
                scrMessageSet(scrStringExt("prize_maxed", "*", MESSAGE_MAX, 0));
            }
        }
        
        if (selX == 2)
        {
            muteBGM();
            scrSfx(soundTransition, 50);
            scrTransition(13, 32, 0, -1, false);
            subState = 3;
            holdFlicker = 32;
        }
    }
}
else if (subState == 2)
{
    var gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
    
    if (!holdFlicker && !gearBlink[gearIndex])
        scr30_MessageFast(GEAR_DESC[gearIndex][gear[gearIndex]]);
    
    if (pressRight)
    {
        scrSfx(soundNaviB, 20);
        holdFlicker = 1;
        
        do
        {
            gearSelX++;
            
            if (gearSelX >= GEAR_X_NUM)
                gearSelX = 0;
            
            gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
        }
        until (gear[gearIndex] >= 0);
    }
    else if (pressLeft)
    {
        scrSfx(soundNaviB, 20);
        holdFlicker = 1;
        
        do
        {
            gearSelX--;
            
            if (gearSelX < 0)
                gearSelX = GEAR_X_NUM - 1;
            
            gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
        }
        until (gear[gearIndex] >= 0);
    }
    else if (pressDown)
    {
        scrSfx(soundNaviB, 20);
        holdFlicker = 1;
        
        do
        {
            gearSelY++;
            
            if (gearSelY >= GEAR_Y_NUM)
                gearSelY = 0;
            
            gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
        }
        until (gear[gearIndex] >= 0);
    }
    else if (pressUp)
    {
        scrSfx(soundNaviB, 20);
        holdFlicker = 1;
        
        do
        {
            gearSelY--;
            
            if (gearSelY < 0)
                gearSelY = GEAR_Y_NUM - 1;
            
            gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
        }
        until (gear[gearIndex] >= 0);
    }
    
    if (fire1pressed)
    {
        mute(soundNaviB);
        scrSfx(soundBackOut, 15);
        selX = 0;
        gearSelX = -1;
        gearSelY = -1;
        subState = 1;
        scrMessageSet("");
        holdFlicker = 1;
    }
    else if (fire2pressed)
    {
        gearIndex = (gearSelY * GEAR_X_NUM) + gearSelX;
        
        if (gear[gearIndex] == GEAR_LEVELS[gearIndex])
        {
            scrSfx(soundNope, 30);
            holdFlicker = 64;
            scrMessageSet(scrStringExt("gear_maxed", "*", MESSAGE_MAX, 0));
            exit;
        }
        
        var gearPrice = GEAR_PRICE[gearIndex][gear[gearIndex]];
        
        if (gearSale[gearIndex])
            gearPrice -= SALE_DISCOUNT;
        
        if (gearHike[gearIndex])
            gearPrice += HIKE_AMOUNT;
        
        gearPrice = max(gearPrice, MIN_PRICE);
        
        if (money < gearPrice)
        {
            scrSfx(soundNope, 30);
            holdFlicker = 64;
            scrMessageSet(scrStringExt("cant_afford", "*", MESSAGE_MAX, 0));
            exit;
        }
        
        scrSfx(soundBuy, 30);
        upgrades++;
        money -= gearPrice;
        moneyDelta -= gearPrice;
        gear[gearIndex]++;
        gearBlink[gearIndex] = 144;
        scrMessageSet(scrStringExt("purchased", GEAR_NAMES[gearIndex], MESSAGE_MAX, 0));
        
        if (gearHike[gearIndex])
        {
            metaTrigger++;
            
            if (metaTrigger >= 3)
            {
                metaTrigger = 0;
                scrMessageSet(scrStringManual("game_meta_message_30", 0));
            }
        }
        else
        {
            metatTrigger = 0;
        }
        
        gearSale[gearIndex] = false;
        gearHike[gearIndex] = false;
    }
}
else if (subState == 3)
{
    if (scrTransitionDone())
        futureState = STATE_PREP_FIGHT;
}
