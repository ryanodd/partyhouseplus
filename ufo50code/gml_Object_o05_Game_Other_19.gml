if (subState == 0)
{
    with (o05_Piece)
        instance_destroy();
    
    while (scr05_GetPieceCount(PIECE_TOWNIE) < STARTING_TOWNIE_COUNT)
        scr05_MakePieceRandom(PIECE_TOWNIE);
    
    subState++;
    stateTimer = 0;
}

if (subState == 1)
{
    if (stateTimer++ >= 60)
    {
        scr05_InitVariables();
        state = STATE_GENERATE_NEXT_ROUND;
        subState = 0;
        stateTimer = 0;
    }
}
