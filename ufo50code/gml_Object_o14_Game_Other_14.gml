if (substate == 0)
{
    substate = 1;
    tSpeak = 20;
    set_view(0, 224);
    sel = 1;
    
    if (debt[currPlayer] >= 1000)
        scr14_MessageSet(scrString("loan_shark_mad_1"));
    else if (debt[currPlayer] >= 500)
        scr14_MessageSet(scrString("loan_shark_mad_2"));
    else if (debt[currPlayer] >= 100)
        scr14_MessageSet(scrStringExt("loan_shark_mad_3", debt[currPlayer], 0, 0));
    else if (debt[currPlayer] == 0)
        scr14_MessageSet(scrStringExt("loan_shark_offer", INTEREST_RATE, 0, 0));
}

if (tSpeak != -1)
{
    if (tSpeak-- <= 0)
    {
        scrSfx(sfx_speak02a, 70);
        tSpeak = -1;
    }
}

var pPos = sel;

if (!loanActionTaken)
{
    if (pressLeft || pressRight)
        sel = !sel;
}
else
{
    sel = 1;
}

if (pressLeft || pressRight)
{
    if (sel == 0)
    {
        if (debt[currPlayer] > 0 && debt[currPlayer] <= scr14_GetCash(currPlayer))
        {
            scr14_MessageSet(scrString("loan_shark_payback"));
        }
        else
        {
            var _loanAmt = string(min(1000, maxBet));
            
            if (debt[currPlayer] >= 1000)
                scr14_MessageSet(scrString("loan_shark_ask_loan_1"));
            else if (debt[currPlayer] >= 500)
                scr14_MessageSet(scrStringExt("loan_shark_ask_loan_2", _loanAmt, 0, 0));
            else
                scr14_MessageSet(scrStringExt("loan_shark_ask_loan_3", _loanAmt, 0, 0));
        }
    }
    
    if (sel == 1)
        scr14_MessageSet(scrString("loan_shark_goodbye"));
}

if (pPos != sel)
{
}

if (fire1pressed)
{
    scrSfx(sfx_select08, 40);
    scr14_ChangeState(STATE_TURN_MAIN);
    exit;
}

if (fire2pressed)
{
    if (sel == 0 && !loanActionTaken)
    {
        if (debt[currPlayer] > 0 && debt[currPlayer] <= scr14_GetCash(currPlayer))
        {
            if (debt[currPlayer] == 0)
            {
            }
            else if (scr14_GetCash(currPlayer) < debt[currPlayer])
            {
            }
            else
            {
                scrSfx(sfx_speak02b, 71);
                scr14_ChangeCash(currPlayer, -debt[currPlayer]);
                debt[currPlayer] = 0;
                sel = 1;
                scr14_MessageSet(scrString("loan_shark_paid_off"));
            }
        }
        else
        {
            scrSfx(sfx_speak02b, 71);
            scr14_ChangeCash(currPlayer, min(1000, maxBet));
            debt[currPlayer] += min(1000, maxBet);
            loanActionTaken = true;
            sel = 1;
            
            if (debt[currPlayer] >= 1000)
                scr14_MessageSet(scrString("loan_shark_get_loan_1"));
            else if (debt[currPlayer] >= 500)
                scr14_MessageSet(scrString("loan_shark_get_loan_2"));
            else
                scr14_MessageSet(scrString("loan_shark_get_loan_3"));
        }
    }
    else if (sel == 1)
    {
        scrSfx(sfx_select08, 40);
        scr14_ChangeState(STATE_TURN_MAIN);
        exit;
    }
}

if (!instance_exists(o14_Hand))
    exit;

if (sel == 0)
{
    o14_Hand.faceLeft = false;
    o14_Hand.x = 112;
    o14_Hand.y = 352;
}
else if (sel == 1)
{
    o14_Hand.faceLeft = false;
    o14_Hand.x = 320;
    o14_Hand.y = 352;
}
