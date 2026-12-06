if (substate == 0)
{
    trigSfx = false;
    set_view(1536, 0);
    cashMax = 0;
    
    for (var i = 0; i < 3; i++)
    {
        if (qBet[i] == winner)
            result[i] = round(odds[winner] * bet[i]);
        else
            result[i] = -bet[i];
        
        if (!ai[i])
        {
            if (result[i] > biggestWin)
                biggestWin = result[i];
            
            if (result[i] < biggestLoss)
                biggestLoss = result[i];
        }
        
        gotBonus[i] = 0;
        
        if (winner != -1)
        {
            if (currQ[winner].sponsor == i)
                gotBonus[i] = sponsorBonus;
        }
        
        if (debt[i] > 0)
            debt[i] += ceil(debt[i] * (INTEREST_RATE / 100));
        
        var cm = 0;
        cm += cash[i];
        
        if (result[i] > 0)
            cm += result[i];
        
        if (gotBonus[i] > 0)
            cm += gotBonus[i];
        
        if (cm > cashMax)
            cashMax = cm;
        
        scr14_ChangeCash(i, cash[i]);
        cash[i] = 0;
        calcMessage = scrString("results_count_cash");
        substate = 1;
    }
}
else if (substate == 1)
{
    if (!trigSfx)
    {
        scrSfxLoop(sfx_money_loop00, 80);
        trigSfx = true;
    }
    
    if ((abs(cashDelta[0]) + abs(cashDelta[1]) + abs(cashDelta[2])) == 0)
    {
        mute(sfx_money_loop00);
        trigSfx = false;
        
        for (var i = 0; i < 3; i++)
        {
            if (result[i] < 0)
                scr14_ChangeCash(i, result[i]);
        }
        
        calcMessage = scrString("results_race_losses");
        substate = 2;
    }
}
else if (substate == 2)
{
    if (!trigSfx)
    {
        scrSfxLoop(sfx_generate_loop01, 80);
        trigSfx = true;
    }
    
    if ((cashDelta[0] + cashDelta[1] + cashDelta[2]) == 0)
    {
        mute(sfx_generate_loop01);
        trigSfx = false;
        
        for (var i = 0; i < 3; i++)
        {
            if (result[i] > 0)
                scr14_ChangeCash(i, result[i]);
        }
        
        calcMessage = scrString("results_race_winnings");
        substate = 3;
    }
}
else if (substate == 3)
{
    if (!trigSfx)
    {
        scrSfxLoop(sfx_money_loop00, 80);
        trigSfx = true;
    }
    
    if ((cashDelta[0] + cashDelta[1] + cashDelta[2]) == 0)
    {
        mute(sfx_money_loop00);
        trigSfx = false;
        
        for (var i = 0; i < 3; i++)
        {
            if (gotBonus[i] > 0)
                scr14_ChangeCash(i, gotBonus[i]);
        }
        
        calcMessage = scrString("results_sponsor_bonus");
        substate = 4;
    }
}
else if (substate == 4)
{
    if (!trigSfx)
    {
        scrSfxLoop(sfx_money_loop00, 80);
        trigSfx = true;
    }
    
    if ((cashDelta[0] + cashDelta[1] + cashDelta[2]) == 0)
    {
        mute(sfx_money_loop00);
        trigSfx = false;
        
        for (var i = 0; i < 3; i++)
        {
            if (debt[i] > 0)
                scr14_ChangeCash(i, -debt[i]);
        }
        
        calcMessage = scrString("results_debt_payment");
        substate = 5;
    }
}
else if (substate == 5)
{
    if (!trigSfx)
    {
        scrSfxLoop(sfx_generate_loop01, 80);
        trigSfx = true;
    }
    
    if ((cashDelta[0] + cashDelta[1] + cashDelta[2]) == 0)
    {
        scrBGM(bgm14_stingWin2, false);
        mute(sfx_generate_loop01);
        trigSfx = false;
        gameWinner = -1;
        var mostCash = -9999999;
        
        for (var i = 0; i < 3; i++)
        {
            if (cash[i] > mostCash)
            {
                mostCash = cash[i];
                gameWinner = i;
            }
        }
        
        if (mostCash >= CHERRY_GOAL)
            calcMessage = scrStringVal("results_winner_cherry", name[gameWinner]);
        else
            calcMessage = scrStringVal("results_winner", name[gameWinner]);
        
        if (numPlayers == 1 && ai[gameWinner] == false && roundsToWin == DEFAULT_NUM_ROUNDS)
        {
            if (mostCash >= CHERRY_GOAL)
            {
                scrWin(2);
            }
            else
            {
                hasGold = true;
                scrWin(1);
            }
        }
        
        scrSaveGame(0);
        substate = 6;
    }
}
else if (substate == 6)
{
    mute(sfx_generate_loop01);
    
    if (fire2pressed)
    {
        muteBGM();
        fire2pressed = false;
        ds_list_destroy(generalPool);
        generalPool = -1;
        ds_list_destroy(quibbles);
        quibbles = -1;
        ds_list_destroy(quibbleDeck);
        quibbleDeck = -1;
        
        if (numPlayers == 1 && ai[gameWinner] == false && roundsToWin == DEFAULT_NUM_ROUNDS)
            substate = 7;
        else
            scrExitToTitleScreen();
    }
}
else if (substate == 7)
{
    substate = 8;
    stateTimer = 5;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 3;
        fontType = 0;
        fontHeight = 8;
        textAdvance = 6;
        scrollLines = 42;
        scrollMax = scrollLines;
        textLingerTime = 280;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_14_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 1);
        }
    }
}
else if (substate == 8)
{
    stateTimer--;
    
    if (stateTimer == 0)
    {
        if (scrChoose(1, 2) == 1)
            instance_create(camera_get_view_x(view_get_camera(0)) - 32, camera_get_view_y(view_get_camera(0)) + 48, o14_QuibbleTitle);
        else
            instance_create(camera_get_view_x(view_get_camera(0)) - 32, camera_get_view_y(view_get_camera(0)) + 160, o14_QuibbleTitle);
        
        stateTimer = scrIRandomRange(60, 180);
    }
    
    if (!ver(oDCut))
        scrExitToTitleScreen();
}
