function scr05_GetPieceCount(arg0)
{
    var pieceCount = 0;
    
    with (o05_Piece)
    {
        if (type == arg0)
            pieceCount++;
    }
    
    return pieceCount;
}
