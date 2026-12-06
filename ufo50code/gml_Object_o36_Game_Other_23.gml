if (substate == 0)
{
    substate = 1;
    global.numPlayers = 1;
    numPlayers = 1;
    cp = 0;
}

if (substate == 1)
{
    if (pressLeft || pressRight)
    {
        scrSfx(soundNaviC, 20);
        
        if (global.numPlayers == 1)
            global.numPlayers = 2;
        else
            global.numPlayers = 1;
        
        numPlayers = global.numPlayers;
    }
    else if (fire2pressed)
    {
        if (global.numPlayers == 1)
            PRESTIGE_GOAL = 4;
        else
            PRESTIGE_GOAL = 3;
        
        if (global.numPlayers == 1)
            STORE_SUPPLY = STORE_SUPPLY_1P;
        else
            STORE_SUPPLY = STORE_SUPPLY_2P;
        
        scrSfx(soundStageSelect, 25);
        
        if (global.cheatID == 1)
            scr36_ChangeState(STATE_SEED_SELECTION);
        else if (global.cheatID == 2)
            scr36_ChangeState(STATE_MAKE_SHOP);
    }
}
