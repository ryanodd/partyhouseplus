function scr05_HighlightTile(arg0, arg1)
{
    var bX = arg0;
    var bY = arg1;
    
    if (!scr05_OnBoard(bX, bY))
        return false;
    
    var tileBelow = instance_position(BOARD_OFF_X + (bX * SQUARE_WIDTH) + (0.5 * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT) + (0.5 * SQUARE_WIDTH), o05_Tile);
    var tileImage;
    
    if (verify(tileBelow))
        tileImage = tileBelow.num;
    else
        tileImage = 0;
    
    if (object_index == o05_GlobalPreview)
        draw_sprite(s05_TileOrange, tileImage, BOARD_OFF_X + (bX * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT));
    else
        draw_sprite(s05_TileYellow, tileImage, BOARD_OFF_X + (bX * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT));
    
    var boss = scr05_GetPiece(bX, bY);
    
    if (verify(boss))
    {
        if (boss.type == PIECE_BOSS)
            boss.bossHighlight[bX - 4][bY - 3] = true;
    }
    
    return true;
}
