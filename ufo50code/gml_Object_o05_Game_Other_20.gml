if (subState == 0)
{
    if (stateTimer == 0)
        scrSfx(soundQuake, 80);
    
    set_view(scrIRandomRange(-2, 2), scrIRandomRange(-2, 2));
    stateTimer++;
    
    if (stateTimer >= 80)
    {
        mute(soundQuake);
        scrSfx(soundBossAppear1, 80);
        set_view(0, 0);
        var centerX = (BOARD_WIDTH / 2) - 1;
        var centerY = (BOARD_HEIGHT / 2) - 1;
        
        with (o05_Piece)
        {
            if (type == PIECE_TOWNIE)
            {
                var loopEscape = 0;
                var gridX = scr05_GetGridX(id);
                var gridY = scr05_GetGridY(id);
                
                while ((gridX >= (centerX - 1) && gridX < (centerX + 3) && gridY >= (centerY - 1) && gridY < (centerY + 3)) || (scr05_GetPiece(gridX, gridY) != -4 && scr05_GetPiece(gridX, gridY) != id))
                {
                    gridX = scrIRandomRange(0, BOARD_WIDTH - 1);
                    gridY = scrIRandomRange(0, BOARD_HEIGHT - 1);
                    
                    if (loopEscape++ >= 32)
                    {
                        instance_destroy();
                        break;
                    }
                }
                
                x = BOARD_OFF_X + (gridX * SQUARE_WIDTH);
                y = BOARD_OFF_Y + (gridY * SQUARE_HEIGHT);
            }
        }
        
        repeat (2)
        {
            var newPiece;
            
            do
                newPiece = scr05_MakePieceRandom(PIECE_HOLE);
            until (newPiece != false);
        }
        
        with (o05_Piece)
        {
            if (type == PIECE_DEMON_MINOR || type == PIECE_DEMON_MAJOR || type == PIECE_DEMON_ELDER)
            {
                var gridX = scr05_GetGridX(id);
                var gridY = scr05_GetGridY(id);
                scr05_MakeExplosion(gridX, gridY, 0);
                instance_destroy();
                scr05_MakePiece(gridX, gridY, PIECE_HOLE);
            }
        }
        
        with (o05_Piece)
        {
            if (type == PIECE_HOLE)
            {
                var loopEscape = 0;
                var gridX = scr05_GetGridX(id);
                var gridY = scr05_GetGridY(id);
                
                while ((gridX >= centerX && gridX < (centerX + 2) && gridY >= centerY && gridY < (centerY + 2)) || (scr05_GetPiece(gridX, gridY) != -4 && scr05_GetPiece(gridX, gridY) != id))
                {
                    gridX = scrIRandomRange(0, BOARD_WIDTH - 1);
                    gridY = scrIRandomRange(0, BOARD_HEIGHT - 1);
                    
                    if (loopEscape++ >= 32)
                    {
                        instance_destroy();
                        break;
                    }
                }
                
                x = BOARD_OFF_X + (gridX * SQUARE_WIDTH);
                y = BOARD_OFF_Y + (gridY * SQUARE_HEIGHT);
            }
        }
        
        var i = centerX - 1;
        
        while (i < (centerX + 3))
        {
            var j = centerY - 1;
            
            while (j < (centerY + 3))
            {
                scr05_MakeExplosion(i, j, 0);
                var k = scr05_GetPiece(i, j);
                
                with (k)
                {
                    if (type != PIECE_HOLE)
                        instance_destroy();
                }
                
                j++;
            }
            
            i++;
        }
        
        boss = scr05_MakePiece(centerX, centerY, PIECE_BOSS);
        boss.image_speed = 0;
        boss.image_index = 0;
        stateTimer = 0;
        subState++;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer == 100)
        boss.image_index = 1;
    
    if (stateTimer == 104)
    {
        boss.image_index = 2;
        scrSfx(soundBossAppear2, 80);
    }
    
    if (stateTimer == 140)
        boss.image_index = 1;
    
    if (stateTimer == 144)
        boss.image_index = 0;
    
    if (stateTimer == 300)
    {
        boss.image_index = 2;
        scrSfx(soundBossAppear3, 80);
    }
    
    if (stateTimer == 308)
        boss.image_index = 3;
    
    if (stateTimer >= 316)
    {
        boss.image_index = 4;
        subState = 2;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 8)
    {
        stateTimer = 0;
        
        if (addCounter < PIECE_GAIN[turn])
        {
            scrSfx(soundPieceCount, 40);
            pieces++;
            addCounter++;
        }
        else
        {
            subState++;
            addCounter = 0;
        }
    }
}

if (subState == 3)
{
    if (debugBoss)
    {
        scr05_MakePiece(3, 2, 0);
        scr05_MakePiece(4, 2, 0);
        scr05_MakePiece(5, 2, 0);
        scr05_MakePiece(6, 2, 0);
        scr05_MakePiece(3, 3, 0);
        scr05_MakePiece(6, 3, 0);
        scr05_MakePiece(3, 4, 0);
        scr05_MakePiece(6, 4, 0);
        scr05_MakePiece(3, 5, 0);
        scr05_MakePiece(4, 5, 0);
        scr05_MakePiece(5, 5, 0);
        scr05_MakePiece(6, 5, 0);
    }
    
    scrBGM(bgm00_boss01);
    detSel = 0;
    currSel = 0;
    o05_Preview.type = sel[currSel];
    rotTimer = 0;
    state = STATE_SELECT_PIECE;
}
