if (subState == 0)
{
    subState = 1;
    
    if (!is_array(cutDialogue))
    {
        subState = 3;
        exit;
    }
    else if (array_length(cutDialogue) == 1 && cutDialogue[0][DIALOGUE_CONTENT] == "")
    {
        subState = 3;
        exit;
    }
    
    cutStep = 0;
    blackScreen = false;
    screenShake = false;
    scrMessageSet("");
}

if (subState == 1)
{
    scrMessageSet(cutDialogue[cutStep][DIALOGUE_CONTENT]);
    scrMessageInsertBreaks(192);
    messageColor = cutDialogue[cutStep][DIALOGUE_COLOR];
    
    with (cutDialogue[cutStep][DIALOGUE_SPEAKER])
        talking = true;
    
    if (cutGivingPermission)
        subState = 4;
    else if (cutBuyingStuff)
        subState = 6;
    else
        subState = 2;
    
    talkerSpecies = SPECIES_NONE;
    
    if (verify(cutDialogue[cutStep][DIALOGUE_SPEAKER]))
        talkerSpecies = cutDialogue[cutStep][DIALOGUE_SPEAKER].species;
    else if (cutDialogue[cutStep][DIALOGUE_SPEAKER] == o41_Max)
        talkerSpecies = SPECIES_MAX;
    
    if (!cutBuyingStuff && textMessageFull != "")
    {
        mute(soundSizeChange);
        scrSfx(soundTextLoop[talkerSpecies], 70, true);
    }
}

if (subState == 2)
{
    stateTimer++;
    var gotoNextStep = false;
    
    if (fire2pressed && textMessageFull != "" && textMessagePos >= textMessageLength)
        gotoNextStep = true;
    
    if (scr41_CutSceneEvent(cutDialogue[cutStep][DIALOGUE_EVENT]))
    {
        scrMessageSet("");
        gotoNextStep = true;
    }
    
    if (textMessagePos == textMessageLength)
    {
        mute(soundTextLoop[talkerSpecies]);
        
        with (cutDialogue[cutStep][DIALOGUE_SPEAKER])
            talking = false;
    }
    
    if (verify(global.mmNPC) && global.mmNPC.category == CAT_ITEM && global.mmNPC.hasStinger && audioTimer++ < 300)
    {
        timer = 0;
        gotoNextStep = false;
    }
    
    if (gotoNextStep)
    {
        mute(soundTextLoop[talkerSpecies]);
        
        with (cutDialogue[cutStep][DIALOGUE_SPEAKER])
            talking = false;
        
        stateTimer = 0;
        cutStep++;
        
        if (cutStep >= array_length(cutDialogue))
        {
            subState = 3;
            exit;
        }
        else
        {
            subState = 1;
        }
    }
    
    if (fire2pressed && textMessageFull != "" && textMessagePos < textMessageLength)
    {
        textMessagePos = textMessageLength;
        mute(soundTextLoop[talkerSpecies]);
        
        with (cutDialogue[cutStep][DIALOGUE_SPEAKER])
            talking = false;
    }
}

if (subState == 3)
{
    scrMessageSet("");
    
    if (cutReward)
    {
        cutReward = false;
        
        with (global.mmNPC)
        {
            if (rewardObj)
            {
                var rwd = instance_create(rewardObjX, rewardObjY, rewardObj);
                scrJPlat_ObjectExitWall(rwd, true);
            }
            
            if (rewardStars)
            {
                global.mmStarsToGain = rewardStars;
                global.mmStarsTimer = 32;
            }
            
            if (rewardEvent)
            {
                other.eventTracker[rewardEvent] += 1;
                scrSaveGame(0);
            }
            
            if (rewardEventReconcile)
            {
                if (rewardEvent == EVENT_OPENED_POT_DOOR || rewardEvent == EVENT_OPENED_COCKROACH_DOOR || rewardEvent == EVENT_ARTIFACT_RETURN)
                {
                    with (o41_Game)
                        scrSfx(soundDoorOpen, 50);
                }
                
                with (o41_Game)
                    scr41_ReconcileEvents();
                
                with (o41_Game)
                    scr41_ObjectReconcile();
                
                scrSaveGame(0);
            }
            
            if (rewardHP)
            {
                global.mmHPgain = global.mmHPmax - global.mmHP;
                global.mmHPtimer = 32;
            }
        }
    }
    
    if (cutTalkAgain)
    {
        subState = 0;
        
        with (global.mmNPC)
        {
            if (merchant)
                other.cutBuyingStuff = true;
        }
        
        scr41_LoadCutScene(-1);
        scrMessageSet(" ");
        exit;
    }
    
    scr41_Unfreeze();
    
    with (o41_Mini)
    {
        controller = 1;
        scrInputClear();
        gravityOn = true;
        itemGainedSprite = -1;
    }
    
    global.mmNPC = -4;
    cutGavePermission = false;
    cutBuyingStuff = false;
    futureState = STATE_PLAY;
    exit;
}

if (subState == 4)
{
    if (textMessagePos >= textMessageLength)
    {
        mute(soundTextLoop[talkerSpecies]);
        
        with (cutDialogue[cutStep][DIALOGUE_SPEAKER])
            talking = false;
        
        subState = 5;
    }
    
    permX = 0;
}

if (subState == 5)
{
    if (pressLeft || pressRight)
    {
        scrSfx(soundMenuNavi, 40);
        permX = !permX;
    }
    
    if (fire2pressed)
    {
        if (permX == 1)
        {
            scrSfx(soundMenuPurchase, 75);
            cutGavePermission = true;
            cutTalkAgain = true;
        }
        
        subState = 3;
    }
}

if (subState == 6)
{
    subState = 7;
    buyX = 0;
}

if (subState == 7)
{
    if (verify(global.mmNPC))
    {
        var oldBuyX = buyX;
        
        if (pressRight)
        {
            do
            {
                buyX++;
                
                if (buyX > 3)
                    buyX = 0;
            }
            until (buyX == 0 || global.mmNPC.buyObject[buyX - 1] != -4);
        }
        
        if (pressLeft)
        {
            do
            {
                buyX--;
                
                if (buyX < 0)
                    buyX = 3;
            }
            until (buyX == 0 || global.mmNPC.buyObject[buyX - 1] != -4);
        }
        
        if (buyX != oldBuyX)
            scrSfx(soundMenuNavi, 40);
    }
    
    if (fire2pressed)
    {
        if (buyX == 0)
        {
            subState = 3;
        }
        else if (verify(global.mmNPC))
        {
            if (global.mmStars < global.mmNPC.buyPrice[buyX - 1])
            {
                scrSfx(soundMenuNope, 50);
            }
            else
            {
                scrSfx(soundMenuPurchase, 75);
                var bought = instance_create(global.mmNPC.rewardObjX, global.mmNPC.rewardObjY, global.mmNPC.buyObject[buyX - 1]);
                
                if (verify(bought))
                {
                    bought.subType = global.mmNPC.buySubType[buyX - 1];
                    bought.level = global.mmNPC.buyLevel[buyX - 1];
                }
                
                scrJPlat_ObjectExitWall(bought, 0);
                scrJPlat_ObjectExitWall(bought, 1);
                global.mmStars -= global.mmNPC.buyPrice[buyX - 1];
                subState = 3;
                
                if (buyX == 3)
                    global.mmNPC.buyObject[2] = -4;
            }
        }
    }
}
