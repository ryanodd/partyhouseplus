if (substate == 0)
{
    phase = PHASE_BUSTED;
    selOn = false;
    stateTimer++;
    
    if (stateTimer > 200)
    {
        selOn = false;
        time[cp]--;
        justBusted[cp] = true;
        
        if (numPlayers == 1 && time[cp] == 0)
        {
            scr36_ChangeState(STATE_LOSE);
            exit;
        }
        else if (numPlayers == 2 && wonGame[0])
        {
            scr36_ChangeState(STATE_WIN);
            exit;
        }
        else
        {
            stateTimer = 0;
            scr36_ChangeState(STATE_PARTY);
            messageColor = global.palette[10];
            scr36_MessageSet(scrString("blame"));
        }
    }
}
