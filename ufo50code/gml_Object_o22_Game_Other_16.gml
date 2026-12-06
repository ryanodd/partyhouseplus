if (substate == 0)
{
    set_view(384, 224);
    
    with (o22_PlayerL)
        other.charsWon[num] = true;
    
    if (numPlayers > 1)
    {
        with (o22_PlayerL2)
            other.charsWon[num] = true;
    }
    
    if (continued)
        scrWin(global.GOLD_WIN);
    else
        scrWin(global.CHERRY_WIN);
    
    scrSaveGame(0);
    scr22_SwitchSub(1);
}

if (substate == 1)
{
    if (fire2pressed)
    {
        scrBGM(bgm22_end);
        
        if (numPlayers == 1)
        {
            if (p1_sel == 0)
                p2_sel = 1;
            
            if (p1_sel == 1)
                p2_sel = 0;
            
            if (p1_sel == 2)
                p2_sel = 0;
            
            if (p1_sel == 3)
                p2_sel = scrChoose(0, 1, 2, 4, 5);
            
            if (p1_sel == 4)
                p2_sel = 3;
            
            if (p1_sel == 5)
                p2_sel = scrChoose(0, 1, 2, 4, 5);
        }
        else if (numPlayers == 4)
        {
            numPlayers = 2;
            
            with (o22_PlayerL2)
                instance_destroy();
            
            with (o22_PlayerR2)
                instance_destroy();
        }
        
        endingMatch = true;
        scr22_SwitchState(STATE_MATCH_PREP);
    }
}
