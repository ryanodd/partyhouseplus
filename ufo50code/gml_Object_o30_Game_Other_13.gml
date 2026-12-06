if (subState == 0)
{
    scrBGM(bgm30_shop);
    subState = 1;
    scrTransition(13, 32, 0, -1, true);
    dropout = false;
    fighter = false;
    controller = scrChoose(1, 2);
    selX = 0;
}
else if (subState == 1)
{
    var minSel, maxSel;
    
    if (controller == 1)
    {
        minSel = 0;
        
        if (!dropout)
            maxSel = 1;
        else
            maxSel = 0;
    }
    else
    {
        minSel = 2;
        
        if (!dropout)
            maxSel = 3;
        else
            maxSel = 2;
    }
    
    if (selX < minSel || selX > maxSel)
        selX = minSel;
    
    if (pressRight)
    {
        scrSfx(soundNaviA, 20);
        holdFlicker = 1;
        selX++;
        
        if (selX > maxSel)
            selX = minSel;
        
        scrMessageSet("");
    }
    
    if (pressLeft)
    {
        scrSfx(soundNaviA, 20);
        holdFlicker = 1;
        selX--;
        
        if (selX < minSel)
            selX = maxSel;
        
        scrMessageSet("");
    }
    
    if (fire2pressed)
    {
        var gearLeft = 0;
        
        for (var i = 0; i < NUM_GEAR; i++)
        {
            if (gear[i] >= 0)
                gearLeft++;
        }
        
        var threatsLeft = MAX_THREATS - threatCount;
        var STAKES_CHANGE;
        
        if (NEW_MULTIPLAYER)
        {
            STAKES_CHANGE = scrChoose(1, 1, 2);
            
            if (threatsLeft <= 1)
                STAKES_CHANGE = 1;
        }
        else
        {
            STAKES_CHANGE = 2;
        }
        
        if (NEW_MULTIPLAYER && threatsLeft > 0)
            gearLeft = -1;
        
        if (dropout && (selX == 0 || selX == 2))
        {
            muteBGM();
            scrSfx(soundTransition, 40);
            holdFlicker = 32;
            scrMessageSet("");
            scrTransition(13, 32, 0, -1, false);
            subState = 3;
        }
        else if (selX == 0 || selX == 2)
        {
            if (gearLeft >= STAKES_CHANGE || threatsLeft >= STAKES_CHANGE)
            {
                scrSfx(soundAddThreat, 30);
                holdFlicker = 1;
                controller = !(controller - 1) + 1;
                scrMessageSet("");
                
                for (var i = 0; i < threatCount; i++)
                    threatBlink[i] = 0;
                
                for (var i = 0; i < NUM_GEAR; i++)
                    gearFlash[i] = 0;
                
                var choice;
                
                do
                    choice = scrChoose(0, 1);
                until ((choice == 0 && gearLeft >= STAKES_CHANGE) || (choice == 1 && threatsLeft >= STAKES_CHANGE));
                
                var str = "";
                
                if (choice == 0)
                {
                    for (var i = 1; i <= STAKES_CHANGE; i++)
                    {
                        var g;
                        
                        do
                            g = scrIRandomRange(0, NUM_GEAR - 1);
                        until (gear[g] >= 0);
                        
                        var lostGear = ds_list_find_value(threatPool, 0);
                        gear[g] = -1;
                        gearFlash[g] = 128;
                        
                        if (i == 2)
                            str += " & ";
                        
                        str += string(GEAR_NAMES[g]);
                        
                        if (i == 2)
                            str += ".";
                    }
                    
                    str = scrStringVal("lost", str);
                    scr30_MessageFast(str);
                }
                
                str = "";
                
                if (choice == 1)
                {
                    if (STAKES_CHANGE == 1)
                        str = scrString("added");
                    else if (STAKES_CHANGE == 2)
                        str = scrString("added_2");
                    
                    for (var i = 1; i <= STAKES_CHANGE; i++)
                    {
                        var newThreat = ds_list_find_value(threatPool, 0);
                        ds_list_delete(threatPool, 0);
                        
                        if (verify(newThreat))
                        {
                            threat[threatCount][TYPE] = newThreat.type;
                            threat[threatCount][AMT] = newThreat.amt;
                            threatBlink[threatCount] = 128;
                            str = string_replace(str, "*", string(threat[threatCount][AMT]));
                            str = string_replace(str, "@", THREAT_NAMES[threat[threatCount][TYPE]]);
                            threatCount++;
                        }
                    }
                    
                    scr30_MessageFast(str);
                }
                
                stateTimer = 0;
                subState = 2;
            }
            else
            {
                scrSfx(soundNope, 30);
                holdFlicker = 1;
                scrMessageSet(scrStringExt("stakes_maxed", "*", MESSAGE_MAX, 0));
            }
        }
        else if (selX == 1 || selX == 3)
        {
            scrSfx(soundNaviB, 35);
            holdFlicker = 1;
            dropout = controller;
            controller = !(controller - 1) + 1;
            fighter = controller;
            scrMessageSet("");
        }
    }
}
else if (subState == 2)
{
    if (stateTimer++ >= 32)
        subState = 1;
}
else if (subState == 3)
{
    if (scrTransitionDone())
        futureState = STATE_PREP_FIGHT;
}
