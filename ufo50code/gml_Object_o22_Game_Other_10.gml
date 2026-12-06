if (substate == 0)
{
    set_view(0, 224);
    scrBGM(bgm22_characterSelect);
    
    with (o22_Ref)
        scr22_SwitchState(STATE_INACTIVE);
    
    if (numPlayers == 1)
    {
        if (winner == LT)
        {
            with (o22_HandRight)
            {
                ready = false;
                readyCount = readyCountMax;
            }
        }
    }
    else if (numPlayers == 2 || numPlayers == 4)
    {
        p1_sel = -1;
        p2_sel = -1;
        
        with (o22_HandLeft)
        {
            ready = false;
            readyCount = readyCountMax;
        }
        
        with (o22_HandRight)
        {
            ready = false;
            readyCount = readyCountMax;
            ai = false;
            visible = true;
            active = true;
        }
        
        with (o22_CharselRight)
            visible = true;
        
        with (o22_PortraitRight)
            visible = true;
    }
    
    scr22_SwitchSub(1);
}
else if (substate == 1)
{
    if (numPlayers == 1)
    {
        scrGetInput(1);
        
        if (fire2pressed)
        {
            scrSfx(sfx_special05, 51);
            
            for (var i = 0; i < 6; i++)
                charsDefeated[i] = false;
            
            numPlayers = 2;
            global.numPlayers = 2;
            scr22_SwitchSub(0);
            exit;
        }
    }
    
    if (instance_exists(o22_HandLeft) && instance_exists(o22_HandRight))
    {
        if (o22_HandLeft.ready && o22_HandRight.ready)
        {
            muteBGM();
            
            if (numPlayers > 1 && p2_sel > -1)
                charsUsed[p2_sel] = true;
            
            if (p1_sel > -1)
                charsUsed[p1_sel] = true;
            
            scr22_SwitchSub(2);
        }
    }
}
else if (substate == 2)
{
    if (miscCount++ >= 120)
        scr22_SwitchState(STATE_MATCH_PREP);
}
