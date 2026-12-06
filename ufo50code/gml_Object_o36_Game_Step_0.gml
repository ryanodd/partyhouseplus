scrGetInput(cp);
generalTimer++;

if (generalTimer > 999999999)
    generalTimer = 0;

if ((generalTimer % 8) == 0)
    flicker8 = !flicker8;

with (o36_Card)
{
    if (flickerTimer)
        flickerTimer--;
    
    if (flickerActionTimer)
        flickerActionTimer--;
}

if (tSelector > 0)
    tSelector--;

if (tNewCard > 0)
    tNewCard--;

if (tFetchNavi > 0)
    tFetchNavi--;

if (tFetchNavi < 0)
    tFetchNavi++;

state = futureState;

switch (state)
{
    case STATE_SCENARIO_SELECT:
        event_user(0);
        break;
    
    case STATE_START_PARTY:
        event_user(1);
        break;
    
    case STATE_PARTY:
        event_user(2);
        break;
    
    case STATE_ROLODEX:
        event_user(3);
        break;
    
    case STATE_FETCH:
        event_user(4);
        break;
    
    case STATE_SCORE:
        event_user(5);
        break;
    
    case STATE_BUSTED:
        event_user(6);
        break;
    
    case STATE_STORE:
        event_user(7);
        break;
    
    case STATE_WIN:
        event_user(8);
        break;
    
    case STATE_LOSE:
        event_user(9);
        break;
    
    case STATE_CREDITS:
        event_user(10);
        break;
    
    case STATE_SEED_SELECTION:
        event_user(11);
        break;
    
    case STATE_MAKE_SHOP:
        event_user(12);
        break;
    
    case STATE_PLAYER_COUNT_SELECTION:
        event_user(13);
        break;
}
