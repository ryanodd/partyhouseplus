function scr05_DrawPiece()
{
    if (global.cheatID == 3)
        return scrChoose(PIECE_BOMB, PIECE_CANNON_D, PIECE_ROCKET, PIECE_PLUS, PIECE_CROSS, PIECE_TOAD, PIECE_SNAKE_H, PIECE_STRAWMAN_D);
    
    var pieceTier = ds_list_find_value(o05_Game.pieceBag, 0);
    ds_list_delete(o05_Game.pieceBag, 0);
    var pieceDraw;
    
    if (pieceTier == 1)
        pieceDraw = scrChoose(PIECE_BOMB, PIECE_CANNON_D, PIECE_ROCKET);
    else if (pieceTier == 2)
        pieceDraw = scrChoose(PIECE_PLUS, PIECE_CROSS, PIECE_TOAD);
    else if (pieceTier == 3)
        pieceDraw = scrChoose(PIECE_SNAKE_H, PIECE_STRAWMAN_D);
    
    if (ds_list_empty(o05_Game.pieceBag))
        scr05_ResetBag();
    
    if (pieceDraw == PIECE_ROCKET)
    {
        if (o05_Game.rocketAlt)
            pieceDraw = PIECE_ROCKET_ALT;
        
        o05_Game.rocketAlt = !o05_Game.rocketAlt;
    }
    
    return pieceDraw;
}
