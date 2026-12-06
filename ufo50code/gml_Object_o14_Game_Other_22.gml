if (substate == 0)
{
    scrSfxLoop(sfx_money_loop00, 80);
    substate = 1;
    set_view(1536, 0);
    var needToSave = false;
    
    for (var i = 0; i < 3; i++)
    {
        if (qBet[i] == winner)
            result[i] = round(odds[winner] * bet[i]);
        else
            result[i] = -bet[i];
        
        needToSave = false;
        
        if (!ai[i])
        {
            if (result[i] > biggestWin)
            {
                biggestWin = result[i];
                needToSave = true;
            }
            
            if (result[i] < biggestLoss)
            {
                biggestLoss = result[i];
                needToSave = true;
            }
        }
        
        scr14_ChangeCash(i, result[i]);
        
        if (winner != -1)
        {
            if (currQ[winner].sponsor == i)
                scr14_ChangeCash(i, sponsorBonus);
        }
    }
    
    if (needToSave)
        scrSaveGame(0);
}

if (substate == 1)
{
    if ((abs(cashDelta[0]) + abs(cashDelta[1]) + abs(cashDelta[2])) == 0)
        mute(sfx_money_loop00);
    
    if (fire2pressed)
    {
        mute(sfx_money_loop00);
        substate = 2;
    }
}

if (substate == 2)
    substate = 3;

if (substate == 3)
{
    if (scrTransitionDone())
        scr14_ChangeState(STATE_ROUND_SETUP);
}
