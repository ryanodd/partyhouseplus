if (subState == 0)
{
    muteBGM();
    
    if (stateTimer == 0)
        scrSfx(soundBossDie, 80);
    
    stateTimer++;
    var centerX = (BOARD_WIDTH / 2) - 1;
    var centerY = (BOARD_HEIGHT / 2) - 1;
    
    if (stateTimer < 200)
    {
        if ((stateTimer % 12) == 0)
        {
            var i = centerX + scrChoose(0, 1);
            var j = centerY + scrChoose(0, 1);
            
            with (boss)
                image_index = 5;
            
            scr05_MakeExplosion(i, j, 1);
        }
    }
    else if (stateTimer < 248)
    {
        if ((stateTimer % 16) == 0)
        {
            scr05_MakeExplosion(centerX, centerY, 0);
            scr05_MakeExplosion(centerX + 1, centerY, 0);
            scr05_MakeExplosion(centerX, centerY + 1, 0);
            scr05_MakeExplosion(centerX + 1, centerY + 1, 0);
            
            with (o05_ExplosionCore)
                depth = -100;
        }
    }
    else
    {
        with (boss)
            image_index = 0;
        
        with (o05_Piece)
        {
            if (type != PIECE_BOSS)
                hp = 1;
        }
        
        subState++;
        stateTimer = 0;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 120)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundCountVillager, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 5)
{
    stateTimer++;
    var waitTime;
    
    if (pieces > 0)
        waitTime = 8;
    else
        waitTime = 24;
    
    if (stateTimer >= waitTime)
    {
        scrSfx(soundCountVillager, 80);
        
        if (pieces > 0)
        {
            leftoverPieces++;
            pieces--;
            stateTimer = 0;
        }
        else
        {
            stateTimer = 0;
            var recalledPiece = false;
            
            with (o05_Piece)
            {
                if (type != PIECE_HOLE && type != PIECE_BOSS && !recalledPiece)
                {
                    recalledPiece = true;
                    other.leftoverPieces++;
                    instance_destroy();
                }
            }
            
            if (!recalledPiece)
            {
                scrSfx(soundDisplayStat, 80);
                subState++;
                stateTimer = 0;
            }
        }
    }
}

if (subState == 6)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        subState++;
        stateTimer = 0;
        
        if ((secs + (60 * mins) + (3600 * hours)) < bestTime)
            bestTime = secs + (60 * mins) + (3600 * hours);
        
        if (hours > 0)
            finalMinutes = 0;
        else
            finalMinutes = 60 - round(mins + (secs / 60));
        
        scrSfx(soundDisplayStat, 80);
    }
}

if (subState == 7)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 8)
{
    stateTimer++;
    
    if (stateTimer >= 40)
    {
        scrSfx(soundDisplayStat, 80);
        subState++;
        stateTimer = 0;
    }
}

if (subState == 9)
{
    stateTimer++;
    
    if (stateTimer == 1)
    {
        finalScore = SCORE_WIN_BONUS + (leftoverPieces * SCORE_PIECE_BONUS) + (finalMinutes * SCORE_MINUTE_PENALTY);
        turn = ROUND_NUM + 1;
        
        if (finalScore >= SCORE_GOAL)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
        
        scrSaveGame(0);
    }
    
    if (stateTimer >= 100)
    {
        subState++;
        stateTimer = 0;
        
        for (var i = 0; i < BOARD_WIDTH; i++)
        {
            for (var j = 0; j < BOARD_HEIGHT; j++)
            {
                if (scr05_GetPiece(i, j) == -4)
                {
                    if (((i + j) % 6) == 0 || (((i + j) % 3) == 0 && finalScore >= (SCORE_GOAL / 2)) || finalScore >= SCORE_GOAL)
                    {
                        var newTownie = scr05_MakePiece(i, j, PIECE_TOWNIE);
                        
                        if (scrChoose(1, 2, 3) == 1)
                        {
                            newTownie.sprite_index = s05_TownieChild;
                            newTownie.image_index = scrChoose(0, 1, 2, 3);
                            newTownie.image_speed = 0;
                        }
                    }
                }
            }
        }
    }
}

if (subState == 10)
{
    if (stateTimer == 0)
        scrBGM(bgm05_stingWin, false);
    
    if (stateTimer < 240)
        stateTimer++;
    
    if (fire2pressed && stateTimer >= 240)
    {
        state = STATE_CREDITS;
        stateTimer = 0;
        subState = 0;
    }
}
