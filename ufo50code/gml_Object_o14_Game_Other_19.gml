if (substate == 0)
{
    substate = 1;
    var n = currPlayer;
    var first = rank[RANK_FASTEST];
    var second = rank[RANK_SECOND_FASTEST];
    var third = rank[RANK_SLOWEST];
    
    if (cash[n] < min(1000, maxBet))
    {
        cash[n] += min(1000, maxBet);
        debt[n] += min(1000, maxBet);
    }
    
    if ((cash[n] - debt[n]) >= min(1000, maxBet))
    {
        cash[n] -= debt[n];
        debt[n] = 0;
    }
    
    var i = rand(0, 2);
    
    if (cash[n] >= 100 && (cash[n] - 100) > maxBet && (stable[0] == -4 || stable[1] == -4))
    {
        if (sponsee[i] != -4)
        {
            cash[n] -= 100;
            sponsee[i].sponsor = n;
            
            if (scrIRandomRange(1, 3) == 1)
                aiTrain[n][i] = false;
            
            scr14_GetStable();
        }
    }
    
    for (i = 0; i < 2; i++)
    {
        if (stable[i] != -4 && aiTrain[n][i])
        {
            trainCost = TRAIN_COST;
            
            if ((stable[i].qSpeed + TRAIN_AMOUNT) > SPEED_UPPER)
                trainCost += (((stable[i].qSpeed + TRAIN_AMOUNT) - SPEED_UPPER) * TRAIN_COST);
            
            if (cash[n] >= trainCost && (cash[n] - trainCost) > 300 && stable[i].qSpeed < 75)
            {
                cash[n] -= trainCost;
                stable[i].qSpeed += TRAIN_AMOUNT;
            }
        }
    }
    
    var good = first;
    var bad = second;
    
    if (rand(1, 2) == 2)
    {
        good = second;
        bad = first;
    }
    
    if (rand(1, 2) == 1 && odds[third] >= 6 && cashGap[n] <= -START_CASH)
    {
        good = third;
        bad = scrChoose(first, second);
    }
    
    var pickedSponsored = false;
    i = rand(0, 2);
    
    repeat (3)
    {
        if (currQ[i].sponsor == n && rand(1, 3) <= 2 && i != third)
        {
            pickedSponsored = true;
            good = i;
            break;
        }
        
        i++;
        
        if (i > 2)
            i = 0;
    }
    
    while (good == bad)
        bad = scrChoose(first, second);
    
    qBet[n] = good;
    var biggestBet = min(maxBet, cash[n]);
    
    if (cashGap[n] > START_CASH)
        bet[n] = rand(0, round(biggestBet / 4));
    else if (cashGap[n] > 0)
        bet[n] = rand(round(biggestBet / 4), round(biggestBet / 2));
    else if (cashGap[n] > -1000)
        bet[n] = rand(round(biggestBet / 2), round(biggestBet));
    else
        bet[n] = biggestBet;
    
    bet[n] = floor(bet[n] / 10) * 10;
    
    if (bet[n] < 10)
        bet[n] = 10;
    
    var potentialProfit = bet[n] * odds[good];
    var t;
    
    if (pickedSponsored && cash[n] >= COST[THUG_GUARD] && rand(1, 2) == 1)
    {
        t = THUG_GUARD;
    }
    else
    {
        var failSafe = 0;
        
        do
        {
            failSafe++;
            t = rand(1, 6);
            
            if (cash[n] < COST[t])
                t = THUG_NOTHING;
            
            if (potentialProfit < (1.5 * COST[t]))
                t = THUG_NOTHING;
            
            if (t == THUG_POISON && poolIndex >= (ds_list_size(generalPool) - 2))
                t = THUG_NOTHING;
            
            if (t == THUG_DRUGS && good == 1)
                t = THUG_NOTHING;
            
            if (t == THUG_LITTER && currQ[bad].clumsy < 5)
                t = THUG_NOTHING;
            
            if (good == third && (t == THUG_GUARD || t == THUG_LITTER))
                t = THUG_NOTHING;
            
            if (good == second && t == THUG_GUARD && scrIRandomRange(1, 2) == 1)
                t = THUG_NOTHING;
        }
        until (t != THUG_NOTHING || failSafe >= 20);
    }
    
    if (t != THUG_NOTHING)
    {
        cash[n] -= COST[t];
        
        if (t == THUG_GUARD || t == THUG_ROIDS)
            scr14_AddThugAction(n, t, good);
        else
            scr14_AddThugAction(n, t, bad);
    }
}

if (fire2pressed || !debugOn)
    scr14_ChangeState(STATE_TURN_SETUP);
