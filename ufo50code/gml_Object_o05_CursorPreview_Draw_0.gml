if (offTimer)
{
    offTimer--;
    exit;
}

if (!verify(o05_Game) || !verify(o05_Cursor))
    exit;

x = o05_Cursor.x;
y = o05_Cursor.y;
gridX = o05_Game.cursorX;
gridY = o05_Game.cursorY;
var drawPreview = false;
var pieceHere;

if (o05_Game.state == STATE_PLACE_PIECE)
{
    drawPreview = true;
    type = o05_Cursor.type;
}
else if (o05_Game.state == STATE_DETONATE)
{
    pieceHere = scr05_GetPiece(gridX, gridY);
    
    if (verify(pieceHere))
    {
        if (pieceHere.type >= 0 && pieceHere.type <= 90)
        {
            drawPreview = true;
            type = pieceHere.type;
        }
    }
}

with (o05_Piece)
{
    bossHighlight[0][0] = false;
    bossHighlight[0][1] = false;
    bossHighlight[1][0] = false;
    bossHighlight[1][1] = false;
}

if (scr05_GetPiece(o05_Game.cursorX, o05_Game.cursorY) != -4)
    drawPreview = false;

if (drawPreview)
{
    if (type == PIECE_BOMB)
    {
        scr05_HighlightTile(gridX - 1, gridY - 1);
        scr05_HighlightTile(gridX, gridY - 1);
        scr05_HighlightTile(gridX + 1, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY);
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX - 1, gridY + 1);
        scr05_HighlightTile(gridX, gridY + 1);
        scr05_HighlightTile(gridX + 1, gridY + 1);
    }
    
    if (type == PIECE_PLUS)
    {
        scr05_HighlightTile(gridX, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY);
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX, gridY + 1);
    }
    
    if (type == PIECE_CROSS)
    {
        scr05_HighlightTile(gridX - 1, gridY - 1);
        scr05_HighlightTile(gridX + 1, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY + 1);
        scr05_HighlightTile(gridX + 1, gridY + 1);
    }
    
    if (type == PIECE_TOAD)
    {
        scr05_HighlightTile(gridX, gridY - 2);
        scr05_HighlightTile(gridX - 2, gridY);
        scr05_HighlightTile(gridX + 2, gridY);
        scr05_HighlightTile(gridX, gridY + 2);
    }
    
    if (type == PIECE_STRAWMAN_D)
    {
        scr05_HighlightTile(gridX, gridY + 1);
        scr05_HighlightTile(gridX - 1, gridY + 1);
        scr05_HighlightTile(gridX + 1, gridY + 1);
    }
    
    if (type == PIECE_STRAWMAN_L)
    {
        scr05_HighlightTile(gridX - 1, gridY);
        scr05_HighlightTile(gridX - 1, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY + 1);
    }
    
    if (type == PIECE_STRAWMAN_U)
    {
        scr05_HighlightTile(gridX, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY - 1);
        scr05_HighlightTile(gridX + 1, gridY - 1);
    }
    
    if (type == PIECE_STRAWMAN_R)
    {
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX + 1, gridY - 1);
        scr05_HighlightTile(gridX + 1, gridY + 1);
    }
    
    if (type == PIECE_SNAKE_H)
    {
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX - 1, gridY);
    }
    
    if (type == PIECE_SNAKE_V)
    {
        scr05_HighlightTile(gridX, gridY + 1);
        scr05_HighlightTile(gridX, gridY - 1);
    }
    
    if (type == PIECE_CANNON_D)
    {
        for (var i = 1; i < BOARD_HEIGHT; i++)
            scr05_HighlightTile(gridX, gridY + i);
    }
    
    if (type == PIECE_CANNON_L)
    {
        for (var i = 1; i < BOARD_WIDTH; i++)
            scr05_HighlightTile(gridX - i, gridY);
    }
    
    if (type == PIECE_CANNON_U)
    {
        for (var i = 1; i < BOARD_HEIGHT; i++)
            scr05_HighlightTile(gridX, gridY - i);
    }
    
    if (type == PIECE_CANNON_R)
    {
        for (var i = 1; i < BOARD_WIDTH; i++)
            scr05_HighlightTile(gridX + i, gridY);
    }
    
    if ((type == PIECE_ROCKET || type == PIECE_ROCKET_ALT) && o05_Game.state == STATE_DETONATE)
    {
        if (pieceHere.target != -1)
        {
            gridX = scr05_GetGridX(pieceHere.target);
            gridY = scr05_GetGridY(pieceHere.target);
            scr05_HighlightTile(gridX - 1, gridY - 1);
            scr05_HighlightTile(gridX, gridY - 1);
            scr05_HighlightTile(gridX + 1, gridY - 1);
            scr05_HighlightTile(gridX - 1, gridY);
            scr05_HighlightTile(gridX + 1, gridY);
            scr05_HighlightTile(gridX - 1, gridY + 1);
            scr05_HighlightTile(gridX, gridY + 1);
            scr05_HighlightTile(gridX + 1, gridY + 1);
        }
    }
    
    if (type == PIECE_ROCKET_PAD || type == PIECE_ROCKET_PAD_ALT)
    {
        scr05_HighlightTile(gridX - 1, gridY - 1);
        scr05_HighlightTile(gridX, gridY - 1);
        scr05_HighlightTile(gridX + 1, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY);
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX - 1, gridY + 1);
        scr05_HighlightTile(gridX, gridY + 1);
        scr05_HighlightTile(gridX + 1, gridY + 1);
    }
    
    if (type == PIECE_CULTIST)
    {
        scr05_HighlightTile(gridX, gridY - 1);
        scr05_HighlightTile(gridX - 1, gridY);
        scr05_HighlightTile(gridX + 1, gridY);
        scr05_HighlightTile(gridX, gridY + 1);
    }
}
