function scr05_MakePiece(arg0, arg1, arg2)
{
    var bX = arg0;
    var bY = arg1;
    var pieceType = arg2;
    
    if (!scr05_OnBoard(bX, bY))
        return false;
    
    var newPiece = instance_create(BOARD_OFF_X + (bX * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT), o05_Piece);
    newPiece.type = pieceType;
    newPiece.sprite_index = scr05_GetPieceSprite(pieceType);
    
    if (newPiece.type == PIECE_DEMON_MAJOR)
        newPiece.hp++;
    
    if (newPiece.type == PIECE_DEMON_ELDER)
        newPiece.hp++;
    
    if (newPiece.type == PIECE_HOLE)
        newPiece.hp += 9999;
    
    if (newPiece.type == PIECE_BOSS)
        newPiece.hp = BOSS_HEALTH;
    
    return newPiece;
}
