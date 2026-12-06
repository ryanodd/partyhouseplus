if (!verify(o05_Game))
    exit;

var pieceHere = scr05_GetPiece(o05_Game.cursorX, o05_Game.cursorY);

if (o05_Game.state == STATE_PLACE_PIECE && pieceHere != -4)
{
    draw_sprite(s05_X, 0, x, y);
    exit;
}

if (o05_Game.state == STATE_DETONATE)
{
    if (pieceHere == -4)
    {
        draw_sprite(s05_X, 0, x, y);
    }
    else if (verify(pieceHere))
    {
        if (pieceHere.type < 0 || pieceHere.type > 90)
            draw_sprite(s05_X, 0, x, y);
    }
}

with (o05_Piece)
    isFlickering = false;

if (o05_Game.state == STATE_DETONATE)
{
    if (verify(pieceHere))
    {
        if (pieceHere.type >= 0 && pieceHere.type <= 90)
            pieceHere.isFlickering = true;
    }
}

draw_self();
