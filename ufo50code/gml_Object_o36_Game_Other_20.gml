if (substate == 0)
{
    substate = 1;
    var dc = instance_create(0, 0, oDCut);
    
    with (dc)
    {
        style = 2;
        scrollX = 216;
        scrollLines = 34;
        scrollMax = scrollLines;
        scrollSpeed = 0.1;
        
        for (var n = 0; n < scrollLines; n++)
            strScroll[n] = scrStringManual("game_credits_36_" + string(n + 1), 0);
    }
    
    cutCharType = CHAR_START;
    cutChar = scr36_CreateCard(cutCharType);
}

if (substate == 1)
{
    if (scrInputAny())
    {
        scr36_ChangeState(STATE_SCENARIO_SELECT);
        
        with (oDCut)
            instance_destroy();
        
        exit;
    }
    
    stateTimer++;
    
    if (fire2pressed)
    {
        substate = 3;
        
        with (oDCut)
            instance_destroy();
        
        exit;
    }
    
    if (stateTimer >= 170)
    {
        with (cutChar)
            instance_destroy();
        
        if (cutCharType == CHAR_END)
            cutCharType = CHAR_PRESTIGE_START;
        else
            cutCharType++;
        
        stateTimer = 0;
        
        if (cutCharType == (CHAR_PRESTIGE_END + 2))
            substate = 2;
        else
            cutChar = scr36_CreateCard(cutCharType);
    }
}

if (substate == 2)
{
    if (!instance_exists(oDCut))
    {
        stateTimer++;
        
        if (stateTimer >= 64)
            substate = 3;
    }
}

if (substate == 3)
{
    scrTransition(-1, 30, 0, -10, false);
    substate = 4;
}

if (substate == 4)
{
    if (scrTransitionDone())
        scr36_ChangeState(STATE_SCENARIO_SELECT);
}
