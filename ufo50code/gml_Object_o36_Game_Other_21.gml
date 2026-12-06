if (substate == 0)
{
    substate = 1;
    digitSel = 0;
    digitMin = 0;
    digitMax = 5;
    
    if (prevState == STATE_PLAYER_COUNT_SELECTION)
    {
        for (var i = digitMin; i <= digitMax; i++)
            digit[i] = 0;
    }
    
    muteBGM();
    
    with (o36_Card)
        instance_destroy();
    
    divider = scr36_CreateCard(CHAR_DIVIDER);
    dividerBanned = scr36_CreateCard(CHAR_DIVIDER_BANNED);
    rolodexExit = scr36_CreateCard(CHAR_ROLODEX_EXIT);
    ds_list_clear(deck[0]);
    ds_list_clear(deck[1]);
    ds_list_clear(draw_pile);
    ds_list_clear(party);
    ds_list_clear(store);
    ds_list_clear(rolodex);
    ds_list_clear(draw_pile_fetch);
    ds_list_clear(booted);
    scr36_SetupScenarios();
    scr36_RandomScenario(scenario[5]);
}

if (substate == 1)
{
    stateTimer++;
    
    if (pressUp)
    {
        scrSfx(sfx_navi01, 20);
        digit[digitSel]++;
        
        if (digit[digitSel] > 9)
            digit[digitSel] = 0;
        
        stateTimer = 0;
    }
    else if (pressDown)
    {
        scrSfx(sfx_navi01, 20);
        digit[digitSel]--;
        
        if (digit[digitSel] < 0)
            digit[digitSel] = 9;
        
        stateTimer = 0;
    }
    else if (pressLeft)
    {
        scrSfx(sfx_navi01, 20);
        digitSel--;
        
        if (digitSel < digitMin)
            digitSel = digitMax;
    }
    else if (pressRight)
    {
        scrSfx(sfx_navi01, 20);
        digitSel++;
        
        if (digitSel > digitMax)
            digitSel = digitMin;
    }
    else if (fire2pressed)
    {
        randSeed = (digit[0] * 100000) + (digit[1] * 10000) + (digit[2] * 1000) + (digit[3] * 100) + (digit[4] * 10) + digit[5];
        
        with (o36_Card)
            instance_destroy();
        
        divider = scr36_CreateCard(CHAR_DIVIDER);
        dividerBanned = scr36_CreateCard(CHAR_DIVIDER_BANNED);
        rolodexExit = scr36_CreateCard(CHAR_ROLODEX_EXIT);
        scr36_SetupScenarios();
        scenarioIndex = 5;
        scr36_RandomScenario(scenario[scenarioIndex]);
        scr36_SetupGame(scenarioIndex);
        scr36_ChangeState(STATE_START_PARTY);
        scrTransition(-1, 30, 0, -1000, false);
    }
}
