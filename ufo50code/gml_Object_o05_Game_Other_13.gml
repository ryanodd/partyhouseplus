if (subState == 0)
{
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
    
    if (fire1pressed)
    {
        scrSfx(soundPieceRotate, 30);
        cancelTimer = 0;
        
        if (scr05_IsRotatable(o05_Cursor.type))
        {
            o05_Cursor.type++;
            
            if (!scr05_IsRotatable(o05_Cursor.type))
                o05_Cursor.type = floor(o05_Cursor.type / 10) * 10;
            
            o05_Cursor.sprite_index = scr05_GetPieceSprite(o05_Cursor.type);
        }
        
        with (o05_CursorPreview)
            offTimer = 3;
    }
    
    o05_Cursor.visible = true;
    o05_Cursor.x = BOARD_OFF_X + (cursorX * SQUARE_WIDTH);
    o05_Cursor.y = BOARD_OFF_Y + (cursorY * SQUARE_HEIGHT);
    
    if (fire2pressed)
    {
        if (scr05_GetPiece(cursorX, cursorY) != -4)
        {
            scrSfx(soundInvalidInteraction, 50);
        }
        else
        {
            scrSfx(soundPiecePlace, 50);
            o05_Cursor.visible = false;
            obj = scr05_MakePiece(cursorX, cursorY, o05_Cursor.type);
            obj.tPlaceFx = 4;
            
            if (obj.type == PIECE_ROCKET || obj.type == PIECE_ROCKET_ALT)
                rocketID[currSel] = obj.id;
            
            if (obj.type == PIECE_ROCKET_PAD || obj.type == PIECE_ROCKET_PAD_ALT)
            {
                currRocket = rocketID[currSel];
                
                if (verify(currRocket))
                    currRocket.target = obj.id;
            }
            
            pieces -= 1;
            totalPieces++;
            subState++;
            stateTimer = 0;
        }
    }
    
    if (fire1)
    {
        cancelTimer++;
        
        if (cancelTimer == 76)
        {
            cancelTimer = 0;
            scrSfx(soundCancel, 40);
            o05_Cursor.visible = false;
            state = STATE_SELECT_PIECE;
            sel[currSel] = o05_Cursor.type;
            exit;
        }
    }
    else
    {
        cancelTimer = 0;
    }
}

if (subState == 1)
{
    if (stateTimer++ >= 8)
    {
        firstPieceHint = false;
        state = STATE_SELECT_PIECE;
        
        if (o05_Cursor.type == PIECE_ROCKET)
            sel[currSel] = PIECE_ROCKET_PAD;
        else if (o05_Cursor.type == PIECE_ROCKET_ALT)
            sel[currSel] = PIECE_ROCKET_PAD_ALT;
        else
            sel[currSel] = scr05_DrawPiece();
        
        o05_Preview.type = sel[currSel];
        rotTimer = 0;
        global.solutionState = false;
        
        for (var i = 0; i < BOARD_WIDTH; i++)
        {
            for (var j = 0; j < BOARD_HEIGHT; j++)
            {
                var _piece = scr05_GetPiece(i, j);
                
                if (verify(_piece))
                {
                    if (_piece.type == PIECE_TOAD)
                    {
                        for (var d = 0; d < 360; d += 90)
                        {
                            var _neighbor = scr05_GetPiece(i + dcos(d), j - dsin(d));
                            
                            if (verify(_neighbor))
                            {
                                if (_neighbor.type == PIECE_CANNON_D || _neighbor.type == PIECE_CANNON_U || _neighbor.type == PIECE_CANNON_R || _neighbor.type == PIECE_CANNON_L)
                                    global.solutionState = true;
                            }
                        }
                    }
                }
            }
        }
    }
}
