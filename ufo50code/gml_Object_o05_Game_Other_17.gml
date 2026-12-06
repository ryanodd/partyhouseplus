o05_Cursor.visible = false;

if (subState == 0)
{
    stateTimer++;
    
    if (stateTimer >= 30)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
        
        if (turn == GARDEN_GOAL)
            scrWin(global.GARDEN_WIN);
        
        if (turn == ROUND_NUM)
        {
            for (var i = 0; i < BOARD_WIDTH; i++)
            {
                for (var j = 0; j < BOARD_HEIGHT; j++)
                {
                    if (scr05_GetPiece(i, j) == -4)
                        scr05_MakePiece(i, j, scrChoose(-1, -2, -3));
                }
            }
            
            demonCounter = 999;
            subState = 4;
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        subState++;
        stateTimer = 3;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 10)
    {
        stateTimer = 0;
        
        if (townieCounter < scr05_GetPieceCount(PIECE_TOWNIE))
        {
            scrSfx(soundCountVillager, 80);
            townieCounter++;
        }
        else if (demonCounter < scr05_GetDemonCount())
        {
            scrSfx(soundCountDemon, 80);
            demonCounter++;
        }
        else
        {
            subState = 4;
        }
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        if (demonCounter > townieCounter)
        {
            state = STATE_GAME_OVER;
            stateTimer = 0;
            exit;
        }
        else
        {
            stateTimer = 0;
            subState = 5;
        }
    }
}

if (subState == 5)
{
    if (global.attractMode)
    {
        scrExitToTitleScreen();
        exit;
    }
    
    if (demonCounter == 0)
    {
        stateTimer++;
        
        if (stateTimer == 40)
        {
            scrSfx(soundSpawnVillager, 80);
            var newTownie;
            
            do
                newTownie = scr05_MakePieceRandom(PIECE_TOWNIE);
            until (newTownie);
            
            newTownie.isFlickering = true;
            var _villagers = scr05_GetPieceCount(PIECE_TOWNIE);
            
            if (_villagers > mostVillagers)
                mostVillagers = _villagers;
        }
        
        if (stateTimer == 140)
        {
            with (o05_Piece)
                isFlickering = false;
            
            stateTimer = 0;
            subState = 6;
        }
    }
    else
    {
        stateTimer = 0;
        subState = 6;
    }
}

if (subState == 6)
{
    if (stateTimer == 0)
        scrBGM(bgm05_stingWin, false);
    
    if (stateTimer < 240)
        stateTimer++;
    
    if (fire2pressed && stateTimer >= 240)
    {
        state = STATE_GENERATE_NEXT_ROUND;
        stateTimer = 0;
        subState = 0;
        turn++;
    }
}
