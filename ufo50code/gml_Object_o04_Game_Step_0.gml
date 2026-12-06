scrGetInput(0);
state = futureState;
timer++;

if (timer > 9999999)
    timer = 0;

switch (state)
{
    case STATE_MAP_SCREEN:
        event_user(0);
        break;
    
    case STATE_LEVEL_GEN:
        event_user(1);
        break;
    
    case STATE_PLAY:
        event_user(2);
        break;
    
    case STATE_MATCH_OVER:
        event_user(3);
        break;
    
    case STATE_INTRO:
        event_user(4);
        break;
    
    case STATE_ENDING:
        event_user(5);
        break;
    
    case STATE_CREDITS:
        event_user(6);
        break;
}

global.solutionState = false;

if (verify(o04_Liz) && verify(o04_Liz.baby))
{
    if (o04_Liz.camo == o04_Liz.SAND && o04_Liz.camo == o04_Liz.baby.camo)
        global.solutionState = true;
}
