if (substate == 0)
{
    substate = 1;
    
    if (prevState == STATE_PLAYER_COUNT_SELECTION)
    {
        for (var i = 0; i < 13; i++)
            customShop[i] = CHAR_START;
    }
    
    customSel = 0;
    oldSel = customSel;
    minSel = 0;
    maxSel = 13;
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
    substate = 2;
    
    for (var i = 0; i < 13; i++)
        customCard[i] = scr36_CreateCard(customShop[i]);
    
    randomizeTimer = 0;
}

if (substate == 2)
{
    if (pressLeft)
        customSel = max(customSel - 1, minSel);
    
    if (pressRight)
        customSel = min(customSel + 1, maxSel);
    
    if (pressDown && customSel <= 6)
        customSel = min(customSel + 7, maxSel);
    
    if (pressUp && customSel >= 7)
        customSel = max(customSel - 7, minSel);
    
    if (customSel != oldSel)
        scrSfx(sfx_navi01, 40);
    
    oldSel = customSel;
    
    if (fire2pressed)
    {
        if (customSel == 13)
        {
            with (o36_Card)
                instance_destroy();
            
            divider = scr36_CreateCard(CHAR_DIVIDER);
            dividerBanned = scr36_CreateCard(CHAR_DIVIDER_BANNED);
            rolodexExit = scr36_CreateCard(CHAR_ROLODEX_EXIT);
            scr36_SetupScenarios();
            scenarioIndex = 5;
            scenarioName[scenarioIndex] = "CUSTOM";
            
            for (var i = 0; i < 13; i++)
                ds_list_add(scenario[scenarioIndex], scr36_CreateCard(customShop[i]));
            
            scr36_SetupGame(scenarioIndex);
            scr36_ChangeState(STATE_START_PARTY);
            scrTransition(-1, 30, 0, -1000, false);
        }
        else
        {
            scrSfx(sfx_navi01, 40);
            customShop[customSel]++;
            
            if (customShop[customSel] > CHAR_PRESTIGE_END)
                customShop[customSel] = CHAR_START;
            else if (customShop[customSel] > CHAR_END && customShop[customSel] < CHAR_PRESTIGE_START)
                customShop[customSel] = CHAR_PRESTIGE_START;
            
            with (customCard[customSel])
                instance_destroy();
            
            customCard[customSel] = scr36_CreateCard(customShop[customSel]);
        }
    }
    else if (fire1pressed)
    {
        if (customSel == 13)
        {
        }
        else
        {
            scrSfx(sfx_navi01, 40);
            customShop[customSel]--;
            
            if (customShop[customSel] < CHAR_START)
                customShop[customSel] = CHAR_PRESTIGE_END;
            else if (customShop[customSel] < CHAR_PRESTIGE_START && customShop[customSel] > CHAR_END)
                customShop[customSel] = CHAR_END;
            
            with (customCard[customSel])
                instance_destroy();
            
            customCard[customSel] = scr36_CreateCard(customShop[customSel]);
        }
    }
    
    if (fire1)
    {
        randomizeTimer++;
        
        if (randomizeTimer >= 60)
        {
            randomizeTimer = 0;
            
            with (o36_Card)
                instance_destroy();
            
            for (var i = 0; i < 11; i++)
            {
                do
                {
                    customShop[i] = scrIRandomRange(CHAR_START, CHAR_END);
                    var j = i - 1;
                    
                    while (j >= 0)
                    {
                        if (customShop[j] == customShop[i])
                            customShop[i] = -1;
                        
                        j--;
                    }
                }
                until (customShop[i] != -1);
            }
            
            for (var i = 11; i < 13; i++)
            {
                do
                {
                    customShop[i] = scrIRandomRange(CHAR_PRESTIGE_START, CHAR_PRESTIGE_END);
                    var j = i - 1;
                    
                    while (j >= 11)
                    {
                        if (customShop[j] == customShop[i])
                            customShop[i] = -1;
                        
                        j--;
                    }
                }
                until (customShop[i] != -1);
            }
            
            for (var i = 0; i < 13; i++)
                customCard[i] = scr36_CreateCard(customShop[i]);
            
            scrSfx(soundRandom, 50, false);
        }
    }
    else
    {
        randomizeTimer = 0;
    }
}
