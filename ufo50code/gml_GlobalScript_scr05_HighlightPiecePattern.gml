function scr05_HighlightPiecePattern(arg0, arg1, arg2)
{
    if (arg0 == PIECE_BOMB)
    {
        scr05_HighlightTile(arg1 - 1, arg2 - 1);
        scr05_HighlightTile(arg1, arg2 - 1);
        scr05_HighlightTile(arg1 + 1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2);
        scr05_HighlightTile(arg1 + 1, arg2);
        scr05_HighlightTile(arg1 - 1, arg2 + 1);
        scr05_HighlightTile(arg1, arg2 + 1);
        scr05_HighlightTile(arg1 + 1, arg2 + 1);
    }
    
    if (arg0 == PIECE_PLUS)
    {
        scr05_HighlightTile(arg1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2);
        scr05_HighlightTile(arg1 + 1, arg2);
        scr05_HighlightTile(arg1, arg2 + 1);
    }
    
    if (arg0 == PIECE_CROSS)
    {
        scr05_HighlightTile(arg1 - 1, arg2 - 1);
        scr05_HighlightTile(arg1 + 1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2 + 1);
        scr05_HighlightTile(arg1 + 1, arg2 + 1);
    }
    
    if (arg0 == PIECE_TOAD)
    {
        scr05_HighlightTile(arg1, arg2 - 2);
        scr05_HighlightTile(arg1 - 2, arg2);
        scr05_HighlightTile(arg1 + 2, arg2);
        scr05_HighlightTile(arg1, arg2 + 2);
    }
    
    if (arg0 == PIECE_STRAWMAN_D)
    {
        scr05_HighlightTile(arg1, arg2 + 1);
        scr05_HighlightTile(arg1 - 1, arg2 + 1);
        scr05_HighlightTile(arg1 + 1, arg2 + 1);
    }
    
    if (arg0 == PIECE_STRAWMAN_L)
    {
        scr05_HighlightTile(arg1 - 1, arg2);
        scr05_HighlightTile(arg1 - 1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2 + 1);
    }
    
    if (arg0 == PIECE_STRAWMAN_U)
    {
        scr05_HighlightTile(arg1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2 - 1);
        scr05_HighlightTile(arg1 + 1, arg2 - 1);
    }
    
    if (arg0 == PIECE_STRAWMAN_R)
    {
        scr05_HighlightTile(arg1 + 1, arg2);
        scr05_HighlightTile(arg1 + 1, arg2 - 1);
        scr05_HighlightTile(arg1 + 1, arg2 + 1);
    }
    
    if (arg0 == PIECE_SNAKE_H)
    {
        scr05_HighlightTile(arg1 + 1, arg2);
        scr05_HighlightTile(arg1 - 1, arg2);
    }
    
    if (arg0 == PIECE_SNAKE_V)
    {
        scr05_HighlightTile(arg1, arg2 + 1);
        scr05_HighlightTile(arg1, arg2 - 1);
    }
    
    if (arg0 == PIECE_CANNON_D)
    {
        for (var i = 1; i < BOARD_HEIGHT; i++)
            scr05_HighlightTile(arg1, arg2 + i);
    }
    
    if (arg0 == PIECE_CANNON_L)
    {
        for (var i = 1; i < BOARD_WIDTH; i++)
            scr05_HighlightTile(arg1 - i, arg2);
    }
    
    if (arg0 == PIECE_CANNON_U)
    {
        for (var i = 1; i < BOARD_HEIGHT; i++)
            scr05_HighlightTile(arg1, arg2 - i);
    }
    
    if (arg0 == PIECE_CANNON_R)
    {
        for (var i = 1; i < BOARD_WIDTH; i++)
            scr05_HighlightTile(arg1 + i, arg2);
    }
    
    if (arg0 == PIECE_ROCKET_PAD || arg0 == PIECE_ROCKET_PAD_ALT)
    {
        scr05_HighlightTile(arg1 - 1, arg2 - 1);
        scr05_HighlightTile(arg1, arg2 - 1);
        scr05_HighlightTile(arg1 + 1, arg2 - 1);
        scr05_HighlightTile(arg1 - 1, arg2);
        scr05_HighlightTile(arg1 + 1, arg2);
        scr05_HighlightTile(arg1 - 1, arg2 + 1);
        scr05_HighlightTile(arg1, arg2 + 1);
        scr05_HighlightTile(arg1 + 1, arg2 + 1);
    }
}
