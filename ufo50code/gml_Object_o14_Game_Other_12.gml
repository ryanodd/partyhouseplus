if (substate == 0)
{
    substate = 1;
    currPlayer++;
    
    if (currPlayer >= 3)
    {
        if (numHumanPlayers <= 1)
            scr14_ChangeState(STATE_RACE_NEWS);
        else
            scr14_ChangeState(STATE_RACE_LOOK_AT_SCREEN);
        
        exit;
    }
    
    with (o14_Hand)
        visible = false;
    
    numSponsees = scr14_GetSponsee();
    scr14_GetStable();
    
    for (i = 0; i < 2; i++)
    {
        if (stable[i] != -4)
        {
            if (!stable[i].trained)
                stable[i].qSpeed -= TRAIN_AMOUNT;
            else
                stable[i].trained = false;
        }
    }
    
    thugActionTaken = false;
    loanActionTaken = false;
    infoActionTaken = false;
    sponsorActionTaken = false;
    infoText = "";
    infoTextShort = "";
    infoQuibble = -1;
    bet[currPlayer] = 10;
    qBet[currPlayer] = 0;
    
    if (cash[currPlayer] < 10)
        cash[currPlayer] = 10;
    
    set_view(1536, 0);
    scr14_SimulateRace();
}

if (ai[currPlayer])
{
    scr14_ChangeState(STATE_TURN_AI);
    exit;
}

if (fire2pressed || numHumanPlayers == 1)
{
    musicTrig = false;
    scr14_ChangeState(STATE_TURN_MAIN);
}
