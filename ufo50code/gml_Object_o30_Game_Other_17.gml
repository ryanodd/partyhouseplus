if (subState == 0)
{
    subState = 1;
    prizeDisplay = 0;
}

if (subState == 1)
{
    if (!verify(o30_BossDying))
        stateTimer++;
    
    if (stateTimer >= 64 && prizeDisplay < prize)
    {
        if (prizeDisplay == 0)
        {
            if (numPlayers == 1)
                scrSfx(soundMoneyCount, 80, true);
            else
                scrBGM(bgm00_alpha_stingWin, false);
        }
        
        prizeDisplay += min(ceil(prize / 100), 10);
        prizeDisplay = min(prizeDisplay, prize);
        
        if (numPlayers == 1 && prizeDisplay == prize)
        {
            mute(soundMoneyCount);
            
            if (prize >= GARDEN_GOAL)
                scrWin(global.GARDEN_WIN);
        }
    }
    
    if (fire2pressed && prizeDisplay == prize)
    {
        if (numPlayers == 1)
        {
            lvl++;
            money += prize;
            scr30_ClearArena();
            
            if (lvl <= LAST_LEVEL)
            {
                scrSfx(soundTransition, 50);
                subState = 3;
                futureState = STATE_SETUP;
            }
            else
            {
                scrSaveGame(0);
                subState = 2;
                scrTransition(15, 64, 0, -1, false);
                
                if (money >= CHERRY_GOAL)
                    scrWin(2);
                else
                    scrWin(1);
            }
        }
        else
        {
            scrSfx(soundTransition, 50);
            wins[controller]++;
            winTimer[controller] = 128;
            scr30_ClearArena();
            futureState = STATE_2P_STATS;
        }
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_WIN_GAME;
}

if (subState == 3)
{
}
