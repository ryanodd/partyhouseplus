metaTrigger = false;
o05_Preview.visible = true;
var currSelP = currSel;
detAvail = false;

with (o05_Piece)
{
    if (type >= 0 && type <= 90)
        other.detAvail = true;
}

if (pieces > 0)
    pieceAvail = true;
else
    pieceAvail = false;

if (pieceAvail && detAvail)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundNaviA, 20);
        detSel = !detSel;
    }
}
else if (pieceAvail)
{
    detSel = false;
}
else
{
    detSel = true;
}

if (!detSel)
{
    if (pressLeft)
        currSel--;
    
    if (pressRight)
        currSel++;
    
    if (currSel < 0)
        currSel = 2;
    
    if (currSel > 2)
        currSel = 0;
    
    if (currSel != currSelP)
        scrSfx(soundNaviA, 20);
    
    if (pressLeft || pressRight || pressUp || pressDown)
    {
        o05_Preview.type = sel[currSel];
        rotTimer = 0;
    }
    
    if (scr05_IsRotatable(o05_Preview.type))
    {
        rotTimer++;
        
        if (rotTimer >= 50)
        {
            rotTimer = 0;
            o05_Preview.type++;
            
            if (!scr05_IsRotatable(o05_Preview.type))
                o05_Preview.type = floor(o05_Preview.type / 10) * 10;
        }
    }
}
else
{
    o05_Preview.type = PIECE_DETONATOR;
}

if (fire2pressed)
{
    if (!detSel)
    {
        scrSfx(soundPieceSelect, 50);
        state = STATE_PLACE_PIECE;
        subState = 0;
        o05_Cursor.visible = false;
        o05_Cursor.type = sel[currSel];
        o05_Cursor.sprite_index = scr05_GetPieceSprite(o05_Cursor.type);
        sel[currSel] = PIECE_NONE;
        var radius = 0;
        var foundOpening = false;
        var xDir;
        
        if (cursorX >= (BOARD_WIDTH / 2))
            xDir = -1;
        else
            xDir = 1;
        
        var yDir;
        
        if (cursorY >= (BOARD_HEIGHT / 2))
            yDir = -1;
        else
            yDir = 1;
        
        var i, j;
        
        do
        {
            radius++;
            i = cursorX + (xDir * radius);
            
            while (i != (cursorX - (xDir * (radius + 1))))
            {
                j = cursorY + (yDir * radius);
                
                while (j != (cursorY - (yDir * (radius + 1))))
                {
                    if (scr05_OnBoard(i, j) && scr05_GetPiece(i, j) == -4)
                    {
                        foundOpening = true;
                        break;
                    }
                    
                    j -= yDir;
                }
                
                if (foundOpening)
                    break;
                
                i -= xDir;
            }
        }
        until (foundOpening);
        
        cursorX = i;
        cursorY = j;
    }
    else
    {
        scrBGM(bgm05_bomb);
        scrSfx(soundDetonatorSelect, 25);
        state = STATE_DETONATE;
        o05_Cursor.visible = true;
        o05_Cursor.sprite_index = s05_GreenHandDet;
    }
}
