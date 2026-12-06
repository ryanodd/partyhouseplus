if (substate == 0)
{
    substate = 1;
    select[0] = 0;
    subselect[0] = 0;
    select[1] = 1;
    subselect[1] = 0;
    
    with (o14_Hand)
        visible = true;
    
    if (numPlayers == 2)
    {
        with (o14_Hand2)
            visible = true;
    }
    
    started[0] = false;
    
    if (numPlayers == 2)
        started[1] = false;
    else
        started[1] = true;
    
    set_view(0, 0);
    generalPool = ds_list_create();
    scr14_DefineQuibbles();
    quibbles = ds_list_create();
    
    for (poolIndex = 0; poolIndex < NUM_QUIBBLES; poolIndex++)
        ds_list_add(quibbles, ds_list_find_value(generalPool, poolIndex));
    
    poolIndex = NUM_QUIBBLES;
    quibbleDeck = ds_list_create();
    
    for (var i = 0; i < 12; i++)
    {
        scr14_GetCurrQ(false);
        ds_list_add(quibbleDeck, currQ[0]);
        ds_list_add(quibbleDeck, currQ[1]);
        ds_list_add(quibbleDeck, currQ[2]);
    }
    
    deckIndex = 0;
    
    for (var i = 0; i < NUM_FAKE_RACES; i++)
    {
        scr14_GetCurrQ(false);
        var fastestQuibble = scr14_SimulateRace();
        currQ[fastestQuibble].wins++;
        currQ[0].races++;
        currQ[1].races++;
        currQ[2].races++;
    }
    
    currRound = 0;
    maxBet = MAX_BET;
    maxBetIncrease = MAX_BET_INCREASE;
    sponsorBonus = SPONSOR_BONUS;
    sponsorBonusIncrease = SPONSOR_BONUS_INCREASE;
    
    for (var i = 0; i < 3; i++)
    {
        cash[i] = START_CASH;
        cashDelta[i] = 0;
        debt[i] = 0;
    }
    
    aiTrain[0][0] = true;
    aiTrain[0][1] = true;
    aiTrain[1][0] = true;
    aiTrain[1][1] = true;
    aiTrain[2][0] = true;
    aiTrain[2][1] = true;
    
    if (global.attractMode)
    {
        scr14_ChangeState(STATE_RACE);
        
        for (var i = 0; i < 3; i++)
        {
            bet[i] = scrIRandomRange(10, 1000);
            qBet[i] = scrIRandomRange(0, 2);
            currQ[i].roids = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].cripple = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].litter = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].drugs = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].poison = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
        }
        
        eventType = scrChoose(EVENT_NONE, EVENT_NONE, EVENT_NONE, EVENT_METEOR, EVENT_GARBAGE, EVENT_POLLUTION);
        
        with (o14_Hand)
            instance_destroy();
        
        exit;
    }
    
    if (global.cheatID == 2)
    {
        scr14_ChangeState(STATE_RACE);
        
        for (var i = 0; i < 3; i++)
        {
            bet[i] = scrIRandomRange(10, 1000);
            qBet[i] = scrIRandomRange(0, 2);
            currQ[i].roids = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].cripple = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].litter = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].drugs = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            currQ[i].poison = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
        }
        
        eventType = scrChoose(EVENT_NONE, EVENT_NONE, EVENT_NONE, EVENT_METEOR, EVENT_GARBAGE, EVENT_POLLUTION);
        
        with (o14_Hand)
            instance_destroy();
        
        exit;
    }
}

if (substate == 1)
{
    var pMax;
    
    if (numPlayers == 2)
        pMax = 1;
    else
        pMax = 0;
    
    for (var p = 0; p <= pMax; p++)
    {
        if (started[p])
            continue;
        
        var sel = select[p];
        var subsel = subselect[p];
        var pPos = sel + (subsel * 10);
        
        if (subsel == 0 || (subsel == 1 && numPlayers == 3))
        {
            if (bPressLeft[p])
                sel--;
            
            if (bPressRight[p])
                sel++;
        }
        
        if (sel < 0)
            sel = 3;
        
        if (sel > 3)
            sel = 0;
        
        if (bPressUp[p])
            subsel--;
        
        if (bPressDown[p])
            subsel++;
        
        if (subsel < 0)
            subsel = 1;
        
        if (subsel > 1)
            subsel = 0;
        
        if (pPos != (sel + (subsel * 10)))
            scrSfx(soundNavi, 20);
        
        if (numPlayers < 3)
        {
            if (subsel == 1)
                sel = 3;
        }
        
        if (p == 0 && numPlayers == 2 && sel == 1 && subsel == 0)
        {
            if (bPressRight[p])
                sel = 2;
            else
                sel = 0;
        }
        
        if (p == 1 && numPlayers == 2 && sel == 0 && subsel == 0)
        {
            if (bPressRight[p])
                sel = 1;
            else
                sel = 3;
        }
        
        if (bFire1pressed[p])
        {
            if (sel < 3)
            {
                mute(sfx_toggle00);
                scrSfx(sfx_random00, 30);
                portrait[sel] = NUM_PORTRAITS;
                pHead[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                pEyes[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                pMouth[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                pNose[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                pHair[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                pBody[sel] = rand(0, NUM_PORTRAIT_FEATURES - 1);
                name[sel] = scr14_RandomName();
            }
            else if (sel == 3)
            {
                if (subsel == 0)
                {
                    scrSfx(sfx_navi04, 25);
                    roundSetting--;
                    
                    if (roundSetting < 0)
                        roundSetting = array_length(NUM_ROUNDS) - 1;
                    
                    roundsToWin = NUM_ROUNDS[roundSetting];
                }
            }
        }
        else if (bFire2pressed[p])
        {
            if (sel < 3)
            {
                if (subsel == 0)
                {
                    mute(sfx_random00);
                    scrSfx(sfx_toggle00, 30);
                    
                    while (true)
                    {
                        portrait[sel]++;
                        
                        if (portrait[sel] >= NUM_PORTRAITS)
                            portrait[sel] = 0;
                        
                        if (sel == 0 && portrait[sel] != portrait[1] && portrait[sel] != portrait[2])
                            break;
                        
                        if (sel == 1 && portrait[sel] != portrait[0] && portrait[sel] != portrait[2])
                            break;
                        
                        if (sel == 2 && portrait[sel] != portrait[0] && portrait[sel] != portrait[1])
                            break;
                    }
                    
                    name[sel] = ALIEN_NAMES[portrait[sel]];
                }
                
                if (subsel == 1)
                    ai[sel] = !ai[sel];
            }
            else if (sel == 3)
            {
                if (subsel == 0)
                {
                    scrSfx(sfx_navi04, 25);
                    roundSetting++;
                    
                    if (roundSetting >= array_length(NUM_ROUNDS))
                        roundSetting = 0;
                    
                    roundsToWin = NUM_ROUNDS[roundSetting];
                }
                else if (subsel == 1)
                {
                    started[p] = true;
                    
                    if (p == 0)
                    {
                        with (o14_Hand)
                            visible = false;
                    }
                    else if (p == 1)
                    {
                        with (o14_Hand2)
                            visible = false;
                    }
                }
            }
        }
        
        var hand;
        
        if (p == 1)
            hand = o14_Hand2;
        else
            hand = o14_Hand;
        
        if (sel < 3)
        {
            if (!verify(hand))
                exit;
            
            if (subsel == 0)
            {
                hand.faceLeft = false;
                hand.x = 16 + (80 * sel);
                hand.y = 96;
            }
            else if (subsel == 1)
            {
                hand.faceLeft = false;
                hand.x = 16 + (80 * sel);
                hand.y = 176;
            }
            
            if (p == 1)
                hand.y += 8;
        }
        else if (sel == 3)
        {
            if (!verify(hand))
            {
                exit;
            }
            else if (subsel == 0)
            {
                hand.faceLeft = false;
                hand.x = 272;
                hand.y = 96;
            }
            else if (subsel == 1)
            {
                hand.faceLeft = false;
                hand.x = 304;
                hand.y = 176;
            }
            
            if (p == 1)
                hand.y += 8;
        }
        
        select[p] = sel;
        subselect[p] = subsel;
    }
    
    numHumanPlayers = !ai[0] + !ai[1] + !ai[2];
    
    if (started[0] && started[1])
        substate = 2;
}

if (substate == 2)
{
    if (stateTimer == 0)
        scrSfxLoop(sfx_generate_loop00, 80);
    
    with (o14_Hand)
        visible = false;
    
    with (o14_Hand2)
        visible = false;
    
    stateTimer++;
    
    if (stateTimer >= (6 * NUM_FAKE_RACES))
    {
        mute(sfx_generate_loop00);
        scr14_ChangeState(STATE_ROUND_SETUP);
        scrResetSpeedRun();
    }
}
