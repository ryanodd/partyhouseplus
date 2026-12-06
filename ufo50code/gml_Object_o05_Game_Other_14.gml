o05_Preview.visible = false;

if (pressLeft)
    cursorX--;

if (pressRight)
    cursorX++;

if (pressUp)
    cursorY--;

if (pressDown)
    cursorY++;

if (cursorX < 0)
    cursorX = BOARD_WIDTH - 1;
else if (cursorX >= BOARD_WIDTH)
    cursorX = 0;

if (cursorY < 0)
    cursorY = BOARD_HEIGHT - 1;
else if (cursorY >= BOARD_HEIGHT)
    cursorY = 0;

o05_Cursor.visible = true;
o05_Cursor.x = BOARD_OFF_X + (cursorX * SQUARE_WIDTH);
o05_Cursor.y = BOARD_OFF_Y + (cursorY * SQUARE_HEIGHT);

if (fire1pressed)
{
    if (turn == ROUND_NUM)
        scrBGM(bgm00_boss01);
    else
        scrBGM(bgm05_gameplay);
    
    scrSfx(soundCancel, 40);
    o05_Cursor.visible = false;
    state = STATE_SELECT_PIECE;
    
    with (o05_Piece)
        isFlickering = false;
    
    exit;
}

if (fire2pressed)
{
    var pieceHere = scr05_GetPiece(cursorX, cursorY);
    
    if (!verify(pieceHere))
    {
        scrSfx(soundInvalidInteraction, 50);
        exit;
    }
    
    if (pieceHere.type < 0 || pieceHere.type > 90)
    {
        scrSfx(soundInvalidInteraction, 50);
        exit;
    }
    
    var explosion = scr05_MakeExplosion(cursorX, cursorY, 1);
    
    with (explosion)
        visible = false;
    
    explodeTimer = EXPLODE_PACE;
    pieceHere.hp = 0;
    cultistsTriggered = false;
    o05_Cursor.visible = false;
    simultaneousKillCount = 0;
    
    if (mins == 5 && secs == 55)
        metaTrigger = true;
    
    state = STATE_EXPLOSIONS;
}
