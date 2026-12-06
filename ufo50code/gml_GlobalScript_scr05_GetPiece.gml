function scr05_GetPiece(arg0, arg1)
{
    var bX = arg0;
    var bY = arg1;
    
    if (!scr05_OnBoard(bX, bY))
        return -4;
    
    var pieceCheck = collision_rectangle(BOARD_OFF_X + (bX * SQUARE_WIDTH) + 4, BOARD_OFF_Y + (bY * SQUARE_HEIGHT) + 4, BOARD_OFF_X + (bX * SQUARE_WIDTH) + 20, BOARD_OFF_Y + (bY * SQUARE_HEIGHT) + 20, o05_Piece, 0, 0);
    return pieceCheck;
}
