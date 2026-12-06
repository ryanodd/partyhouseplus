function scr05_MakePieceRandom(arg0)
{
    var i = scrIRandomRange(0, BOARD_WIDTH - 1);
    var j = scrIRandomRange(0, BOARD_HEIGHT - 1);
    
    if (scr05_GetPiece(i, j) == -4)
    {
        obj = scr05_MakePiece(i, j, arg0);
        return obj;
    }
    else
    {
        return false;
    }
}
