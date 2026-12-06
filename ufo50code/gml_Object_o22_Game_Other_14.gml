if (substate == 0)
{
    if (!endingMatch)
        scrBGM(bgm22_stingMatchEnd, false);
    
    with (o22_Ref)
    {
        scr22_SwitchState(STATE_AWARD_POINT);
        lookDirection = other.winner;
    }
    
    with (o22__Player)
        scr22_SwitchState(STATE_POSE);
    
    if (winner == LT)
    {
        with (o22_PlayerL)
            sprite_index = sprWin;
        
        with (o22_PlayerR)
        {
            sprite_index = sprLose;
            alarm[11] = 1;
        }
    }
    else if (winner == RT)
    {
        with (o22_PlayerL)
        {
            sprite_index = sprLose;
            alarm[11] = 1;
        }
        
        with (o22_PlayerR)
            sprite_index = sprWin;
    }
    else
    {
        with (o22_PlayerL)
        {
            sprite_index = sprLose;
            alarm[11] = 1;
        }
        
        with (o22_PlayerL)
        {
            sprite_index = sprLose;
            alarm[11] = 1;
        }
    }
    
    scr22_SwitchSub(1);
}
else if (substate == 1)
{
    if (miscCount++ >= 360)
    {
        if (!endingMatch)
            muteBGM();
        
        with (o22_Ref)
        {
            state = -1;
            origX = x;
            origY = y;
            miscCount = 0;
            sweatToggle = false;
            visible = false;
        }
        
        with (o22_iCaltrop)
            instance_destroy();
        
        with (o22_iBomb)
            instance_destroy();
        
        if (numPlayers == 1 || numPlayers == 4)
        {
            if (winner == LT)
            {
                with (o22_PlayerR)
                    other.charsDefeated[num] = true;
                
                if (numPlayers == 4)
                {
                    with (o22_PlayerR2)
                        other.charsDefeated[num] = true;
                }
                
                var numDefeated = 0;
                
                for (var i = 0; i < 6; i++)
                {
                    if (charsDefeated[i])
                        numDefeated++;
                    
                    if (p1_sel == i)
                        numDefeated++;
                    
                    if (numPlayers == 4 && p2_sel == i)
                        numDefeated++;
                }
                
                if (numDefeated >= (GARDEN_GOAL + 1))
                    scrWin(global.GARDEN_WIN);
                
                scrSaveGame(0);
                
                if (numDefeated == 6)
                {
                    scr22_SwitchState(STATE_VICTORY);
                }
                else
                {
                    matchCount++;
                    
                    if (numPlayers == 1)
                        scr22_SwitchSub(2);
                    else if (numPlayers == 4)
                        scr22_SwitchState(STATE_MATCH_PREP);
                }
            }
            else
            {
                scrSaveGame(0);
                scr22_SwitchState(STATE_GAME_OVER);
            }
        }
        else
        {
            if (winner != 2)
                wins[winner]++;
            
            scr22_SwitchSub(2);
        }
    }
}
else if (substate == 2)
{
    if (miscCount++ >= 30)
        scr22_SwitchState(STATE_CHAR_SELECT);
}
