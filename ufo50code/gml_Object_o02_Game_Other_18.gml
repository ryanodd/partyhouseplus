SUB_INIT = 0;
SUB_NAV = 1;

if (substate == SUB_INIT)
{
    if (statePrev != STATE_MATCH_OVER)
        rank = -10;
    
    puzzleY = 0;
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    if (pressUp || pressDown)
        puzzleY = !puzzleY;
    
    if (puzzleY == 0)
    {
        if (pressRight)
            MOVES_PER_TURN++;
        
        if (MOVES_PER_TURN > 9)
            MOVES_PER_TURN = 0;
        
        if (pressLeft)
            MOVES_PER_TURN--;
        
        if (MOVES_PER_TURN < 0)
            MOVES_PER_TURN = 9;
    }
    
    if (puzzleY == 1)
    {
        if (pressRight)
            rank += 10;
        
        if (rank > 300)
            rank = -10;
        
        if (pressLeft)
            rank -= 10;
        
        if (rank < -10)
            rank = 300;
    }
    
    if (fire2pressed)
    {
        movesLeft = 0;
        
        if (rank == -10)
        {
            lvl = SINGLE_PLAYER_LEVELS + 2;
            mode = MODE_ENDLESS;
        }
        else
        {
            lvl = SINGLE_PLAYER_LEVELS + 1;
            mode = MODE_RANKED;
        }
        
        scrSwitchState(STATE_LEVEL_GEN);
    }
}
