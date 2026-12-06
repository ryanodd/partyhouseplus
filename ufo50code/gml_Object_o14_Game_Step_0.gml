if (futurestate != state)
{
    prevstate = state;
    state = futurestate;
    substate = 0;
    stateTimer = 0;
}

if (scrTransitionDone())
{
    if (state == STATE_GAME_SETUP)
        scrGetInputBoth();
    else if (state == STATE_TURN_AI || state == STATE_RACE_NEWS || state == STATE_RACE || state == STATE_RACE_RESULTS || state == STATE_GAME_END || state == STATE_GAME_RESULTS || state == STATE_RACE_LOOK_AT_SCREEN)
        scrGetInput(0);
    else if (numPlayers == 1 || numPlayers == 3 || (numPlayers == 2 && currPlayer == 0))
        scrGetInput(0);
    else
        scrGetInput(1);
}
else
{
    scrInputClear();
}

timer++;

if (timer >= 9999999)
    timer = 0;

switch (state)
{
    case STATE_GAME_SETUP:
        event_user(0);
        break;
    
    case STATE_ROUND_SETUP:
        event_user(1);
        break;
    
    case STATE_TURN_SETUP:
        event_user(2);
        break;
    
    case STATE_TURN_MAIN:
        event_user(3);
        break;
    
    case STATE_TURN_LOAN_SHARK:
        event_user(4);
        break;
    
    case STATE_TURN_THUG:
        event_user(5);
        break;
    
    case STATE_TURN_INFO:
        event_user(6);
        break;
    
    case STATE_TURN_SPONSOR:
        event_user(7);
        break;
    
    case STATE_TURN_STABLE:
        event_user(8);
        break;
    
    case STATE_TURN_AI:
        event_user(9);
        break;
    
    case STATE_RACE_NEWS:
        event_user(10);
        break;
    
    case STATE_RACE:
        event_user(11);
        break;
    
    case STATE_RACE_RESULTS:
        event_user(12);
        break;
    
    case STATE_GAME_END:
        event_user(13);
        break;
    
    case STATE_GAME_RESULTS:
        event_user(14);
        break;
    
    case STATE_RACE_LOOK_AT_SCREEN:
        event_user(15);
        break;
}

for (i = 0; i < 3; i++)
{
    var numRepeats = 1;
    
    if (state == STATE_GAME_RESULTS)
        numRepeats = 2;
    
    if (abs(cashDelta[i]) > 1000)
        numRepeats = 24;
    else if (abs(cashDelta[i]) > 300)
        numRepeats = 8;
    else if (abs(cashDelta[i]) > 100)
        numRepeats = 4;
    
    repeat (numRepeats)
    {
        if (cashDelta[i] > 0)
        {
            cashDelta[i]--;
            cash[i]++;
        }
        else if (cashDelta[i] < 0)
        {
            cashDelta[i]++;
            cash[i]--;
            
            if (cash[i] < 10 && (state != STATE_GAME_RESULTS || substate != 5))
            {
                cash[i] = 10;
                cashDelta[i] = 0;
            }
        }
    }
}

for (i = 0; i < 3; i++)
{
    if ((timer % 48) == 0)
    {
        if (trainDelta[i] > 0 && stable[i] != -4)
        {
            trainDelta[i]--;
            stable[i].qSpeed++;
        }
    }
}
