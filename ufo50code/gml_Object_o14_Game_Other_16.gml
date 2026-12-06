if (substate == 0)
{
    substate = 1;
    tSpeak = 20;
    set_view(384, 224);
    sel = 0;
    subsel = 1;
    
    if (infoText == "")
    {
        scr14_MessageSet(scrString("info_got_a_tip"));
        var r = scrIRandomRange(1, 8);
        infoText = scrString("tip") + ":" + global.CARRIAGE_RETURN + global.CARRIAGE_RETURN;
        infoText += scrString("tip_" + string(r));
    }
    else
    {
        scr14_MessageSet(scrString("info_welcome_back"));
    }
}

if (substate == 1)
{
    if (tSpeak != -1)
    {
        if (tSpeak-- <= 0)
        {
            scrSfx(sfx_speak00a, 70);
            tSpeak = -1;
        }
    }
    
    var pPos = subsel;
    
    if (pressUp)
        subsel--;
    
    if (pressDown)
        subsel++;
    
    if (subsel < 0)
        subsel = 1;
    
    if (subsel > 1)
        subsel = 0;
    
    if (infoActionTaken)
        subsel = 1;
    
    if (pPos != subsel)
    {
    }
    
    if (pressUp || pressDown)
    {
        if (subsel == 0)
        {
            scr14_MessageSet(scrString("info_buy_1"));
        }
        else if (subsel == 1)
        {
            if (!infoActionTaken)
                scr14_MessageSet(scrString("info_goodbye"));
        }
    }
    
    if (fire1pressed)
    {
        scrSfx(sfx_select08, 40);
        scr14_ChangeState(STATE_TURN_MAIN);
        exit;
    }
    
    if (fire2pressed)
    {
        if (subsel == 0)
        {
            if (scr14_GetCash(currPlayer) >= INFO_COST)
            {
                scrSfx(sfx_navi01, 30);
                scrMessageSet(scrString("info_buy_2"));
                scrMessageInsertBreaks(256);
                substate = 2;
            }
            else
            {
                scrSfx(soundInactive, 55);
                scr14_MessageSet(scrString("info_low_cash"));
            }
        }
        
        if (subsel == 1)
        {
            scrSfx(sfx_select08, 40);
            scr14_ChangeState(STATE_TURN_MAIN);
            exit;
        }
    }
    
    if (!instance_exists(o14_Hand))
        exit;
    
    if (subsel == 0)
    {
        o14_Hand.faceLeft = false;
        o14_Hand.x = 672;
        o14_Hand.y = 320;
    }
    else
    {
        o14_Hand.faceLeft = false;
        o14_Hand.x = 704;
        o14_Hand.y = 352;
    }
}
else if (substate == 2)
{
    var pPos = subsel;
    
    if (pressUp)
        subsel--;
    
    if (pressDown)
        subsel++;
    
    if (subsel < 0)
        subsel = 3;
    
    if (subsel > 3)
        subsel = 0;
    
    if (pPos != subsel)
        scrSfx(sfx_navi01, 25);
    
    if (fire2pressed)
    {
        if (subsel == 3)
        {
            scrSfx(sfx_deselect01, 30);
            sel = 3;
            subsel = 1;
            substate = 1;
            scr14_MessageSet(scrString("info_cancel"));
        }
        else if (scr14_GetCash(currPlayer) >= INFO_COST)
        {
            scrSfx(sfx_speak00b, 71);
            infoActionTaken = true;
            infoQuibble = subsel;
            var clumsyStr;
            
            if (currQ[infoQuibble].clumsy > 8)
                clumsyStr = scrString("very_clumsy");
            else if (currQ[infoQuibble].clumsy > 6)
                clumsyStr = scrString("clumsy");
            else if (currQ[infoQuibble].clumsy > 4)
                clumsyStr = "";
            else if (currQ[infoQuibble].clumsy > 2)
                clumsyStr = scrString("steady");
            else
                clumsyStr = scrString("very_steady");
            
            var speedStr;
            
            if (infoQuibble == scr14_GetRanking(RANK_FASTEST))
                speedStr = scrString("fastest");
            else if (infoQuibble == scr14_GetRanking(RANK_SECOND_FASTEST))
                speedStr = scrString("second_fastest");
            else if (infoQuibble == scr14_GetRanking(RANK_SLOWEST))
                speedStr = scrString("slowest");
            
            infoText = currQ[infoQuibble].name + ":" + global.CARRIAGE_RETURN + global.CARRIAGE_RETURN + speedStr + " " + scrString("quibble_in_race") + ".";
            
            if (clumsyStr != "")
                infoText += (global.CARRIAGE_RETURN + global.CARRIAGE_RETURN + clumsyStr + ".");
            
            if (eventType)
            {
                if (eventType == EVENT_METEOR)
                    infoText += (global.CARRIAGE_RETURN + global.CARRIAGE_RETURN + scrString("tip_meteor"));
                
                if (eventType == EVENT_POLLUTION)
                    infoText += (global.CARRIAGE_RETURN + global.CARRIAGE_RETURN + scrString("tip_pollution"));
                
                if (eventType == EVENT_GARBAGE)
                    infoText += (global.CARRIAGE_RETURN + global.CARRIAGE_RETURN + scrString("tip_garbage"));
            }
            
            if (speedStr == scrString("second_fastest"))
                speedStr = scrStringExt("second_fastest_abbrev", 0, 8, 0);
            
            if (clumsyStr == scrString("very_clumsy"))
                clumsyStr = scrStringExt("very_clumsy_abbrev", 0, 8, 0);
            
            if (clumsyStr == scrString("very_steady"))
                clumsyStr = scrStringExt("very_steady_abbrev", 0, 8, 0);
            
            infoTextShort = speedStr;
            
            if (clumsyStr != "")
                infoTextShort += ("," + clumsyStr);
            
            sel = 0;
            subsel = 1;
            substate = 1;
            scr14_ChangeCash(currPlayer, -INFO_COST);
            scr14_MessageSet(scrString("info_buy_3"));
        }
        else
        {
            scrSfx(soundInactive, 55);
            scr14_MessageSet(scrString("info_low_cash"));
        }
    }
    
    if (!instance_exists(o14_Hand))
        exit;
    
    o14_Hand.faceLeft = false;
    o14_Hand.x = 432;
    o14_Hand.y = 302 + (subsel * 16);
    
    if (subsel == 3)
        o14_Hand.y += 16;
}
