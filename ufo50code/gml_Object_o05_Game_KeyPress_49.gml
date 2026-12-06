exit;

if (turn != ROUND_NUM)
{
    turn++;
    
    with (o05_Piece)
    {
        if (type < 0)
            instance_destroy();
    }
    
    state = STATE_GENERATE_NEXT_ROUND;
    subState = 0;
    stateTimer = 0;
    exit;
}
