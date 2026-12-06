scrGetInput(0);

switch (state)
{
    case STATE_GAME_OVER:
        event_user(0);
        break;
    
    case STATE_VICTORY:
        event_user(1);
        break;
    
    case STATE_SELECT_PIECE:
        event_user(2);
        break;
    
    case STATE_PLACE_PIECE:
        event_user(3);
        break;
    
    case STATE_DETONATE:
        event_user(4);
        break;
    
    case STATE_EXPLOSIONS:
        event_user(5);
        break;
    
    case STATE_GENERATE_NEXT_ROUND:
        event_user(6);
        break;
    
    case STATE_ROUND_OVER:
        event_user(7);
        break;
    
    case STATE_INTRO:
        event_user(8);
        break;
    
    case STATE_RESTART:
        event_user(9);
        break;
    
    case STATE_BOSS_APPEAR:
        event_user(10);
        break;
    
    case STATE_CREDITS:
        event_user(11);
        break;
}
