if (inputPlayer == 3)
    scrGetInputBoth();
else if (inputPlayer != 0)
    scrGetInput(inputPlayer - 1);

timer++;

if ((timer / 10) == round(timer / 10))
    flicker10 = !flicker10;

if ((timer / 8) == round(timer / 8))
    flicker8 = !flicker8;

switch (state)
{
    case STATE_MODE_SELECT:
        event_user(0);
        break;
    
    case STATE_DRAFT:
        event_user(1);
        break;
    
    case STATE_FREE_PICK:
        event_user(2);
        break;
    
    case STATE_MATCH_SETUP:
        event_user(3);
        break;
    
    case STATE_TUTORIAL:
        event_user(4);
        break;
    
    case STATE_PLAY:
        event_user(5);
        break;
    
    case STATE_MATCH_OVER:
        event_user(6);
        break;
    
    case STATE_NEXT_GAME:
        event_user(7);
        break;
    
    case STATE_GAME_OVER:
        event_user(8);
        break;
    
    case STATE_WIN_GAME:
        event_user(9);
        break;
    
    case STATE_PRE_MATCH:
        event_user(10);
        break;
}
