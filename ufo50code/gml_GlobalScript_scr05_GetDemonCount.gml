function scr05_GetDemonCount()
{
    var demonCount = 0;
    demonCount += scr05_GetPieceCount(PIECE_DEMON_MINOR);
    demonCount += scr05_GetPieceCount(PIECE_DEMON_MAJOR);
    demonCount += scr05_GetPieceCount(PIECE_DEMON_ELDER);
    return demonCount;
}
