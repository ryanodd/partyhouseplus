draw_set_color(c_white);
scrSetFont(global.fontFancyShort);

if (state == STATE_MENU)
{
    var _yshift = 0;
    scrFillScreen(0);
    draw_set_color(c_white);
    scrStringDraw(112, 96 + _yshift, "campaign_mode");
    scrStringDraw(112, 112 + _yshift, "ranked_mode");
    scrStringDraw(112, 128 + _yshift, "survival_mode");
    scrStringDraw(112, 80 + _yshift, "instructions");
    draw_set_color(global.palette[2]);
    var highestLevel = 1;
    
    for (var i = 1; i <= SINGLE_PLAYER_LEVELS; i++)
    {
        if (levelsComplete[i])
            highestLevel++;
    }
    
    if (highestLevel > 1)
        draw_set_color(global.palette[2]);
    else
        draw_set_color(global.palette[16]);
    
    if (beatCampaign)
        scrStringDraw(232, 96, "victory");
    else
        scrStringDrawVal(232, 96 + _yshift, "level_x", min(SINGLE_PLAYER_LEVELS, highestLevel));
    
    if (rank > 0)
        draw_set_color(global.palette[2]);
    else
        draw_set_color(global.palette[16]);
    
    scrStringDrawVal(232, 112 + _yshift, "rank_x", rank + rankDelta);
    
    if (highScore > 0)
        draw_set_color(global.palette[2]);
    else
        draw_set_color(global.palette[16]);
    
    scrStringDrawVal(232, 128 + _yshift, "points_x", highScore);
    draw_sprite(s02_Arrow, 0, 72, ((86 + (menuY * 16)) - 16) + _yshift);
}

if (state == STATE_HOW_TO_PLAY)
{
    scrFillScreen(0);
    var _textX = (384 - (textMessageLength * 8)) / 2;
    draw_text(_textX, 16, scrMessageWrite(3));
    draw_sprite(s02_Tutorial, animFrame, 96, 48);
}

if (state == STATE_LEVEL_SELECT)
{
    scrFillScreen(0);
    draw_sprite(s02_LevelBanner, 0, 0, 0);
    draw_set_color(c_black);
    
    if (players == 1)
    {
        draw_text_centered(192, 16, levels[lvl][NAME], 8);
        scrSetFont(global.fontFancyShort);
        draw_set_color(global.palette[26]);
        draw_text_ce(192, 32, scrStringVal("level", lvl), 4);
    }
    else
    {
        draw_text_centered(192, 16, levels[lvl][NAME], 8);
    }
    
    if (flicker10 && selY[RED] == 0)
    {
        if (lvl > 1)
            draw_sprite(s02_LevelSelect, 0, 104, 12);
        
        if (lvl < TOTAL_LEVELS && canAdvance)
            draw_sprite_ext(s02_LevelSelect, 0, 280, 12, -1, 1, 0, c_white, 1);
    }
    
    if (players == 2 && lvl >= (TOTAL_LEVELS - 1))
        draw_sprite_ext(s02_LevelSelect, 0, 184, 48, 1, 1, 90, c_white, 1);
    
    draw_set_color(c_white);
    scrStringDrawExt(184, 112, "vs", 0, 4, 1);
    
    if (players == 1 || lvl < (TOTAL_LEVELS - 1))
    {
        var totalFrequency = 0;
        var rows = 0;
        var drawX = 3;
        var drawY = 0;
        var startX = 32;
        
        for (var i = RED_GRUNTS; i <= RED_SHIELDMEN; i++)
            totalFrequency += levels[lvl][i];
        
        if (totalFrequency <= 4)
            rows = 1;
        else if (totalFrequency <= 8)
            rows = 2;
        else if (totalFrequency <= 12)
            rows = 3;
        
        if (rows == 1)
            startY = 96;
        else if (rows == 2)
            startY = 80;
        else if (rows == 3)
            startY = 64;
        
        for (var i = RED_GRUNTS; i <= RED_SHIELDMEN; i++)
        {
            for (var j = 0; j < levels[lvl][i]; j++)
            {
                draw_sprite(scr02_GetSprite(i, 0), 0, (drawX * 32) + startX, (drawY * 32) + startY);
                drawX -= 1;
                
                if (drawX < 0)
                {
                    drawX = 3;
                    drawY++;
                }
            }
        }
        
        totalFrequency = 0;
        rows = 0;
        drawX = 0;
        drawY = 0;
        startX = 224;
        
        for (var i = BLUE_GRUNTS; i <= BLUE_SHIELDMEN; i++)
            totalFrequency += levels[lvl][i];
        
        if (totalFrequency <= 4)
            rows = 1;
        else if (totalFrequency <= 8)
            rows = 2;
        else if (totalFrequency <= 12)
            rows = 3;
        
        if (rows == 1)
            startY = 96;
        else if (rows == 2)
            startY = 80;
        else if (rows == 3)
            startY = 64;
        
        for (var i = BLUE_GRUNTS; i <= BLUE_SHIELDMEN; i++)
        {
            for (var j = 0; j < levels[lvl][i]; j++)
            {
                draw_sprite(scr02_GetSprite(i, 0), 0, (drawX * 32) + startX, (drawY * 32) + startY);
                drawX += 1;
                
                if (drawX > 3)
                {
                    drawX = 0;
                    drawY++;
                }
            }
        }
        
        if (levels[lvl][AI_BUFF] > 0)
        {
            drawY = rows;
            draw_set_color(global.palette[16]);
            draw_text(startX, (drawY * 32) + startY + 8, scrStringVal("extra_units", round(levels[lvl][AI_BUFF])));
        }
        
        for (var i = 0; i < levels[lvl][RED_HP]; i++)
            draw_sprite(s02_Flag, 0, 136 - (24 * i), 168);
        
        for (var i = 0; i < levels[lvl][BLUE_HP]; i++)
            draw_sprite_ext(s02_Flag, 0, 248 + (24 * i), 168, -1, 1, 0, c_white, 1);
    }
    else
    {
        for (var i = 0; i < 8; i++)
        {
            var currUnit;
            
            if (lvl == (TOTAL_LEVELS - 1))
                currUnit = custom[RED][i];
            else if (lvl == TOTAL_LEVELS)
                currUnit = customRandom[RED][i];
            
            var drawX, drawY;
            
            if (i < 4)
            {
                drawX = 128 - (32 * i);
                drawY = 80;
            }
            else
            {
                drawX = 128 - (32 * (i - 4));
                drawY = 112;
            }
            
            if (flickerCustom[0] || i != selIndex[RED])
                draw_sprite(scr02_GetSprite(currUnit, 0), 0, drawX, drawY);
        }
        
        for (var i = 0; i < 8; i++)
        {
            var currUnit;
            
            if (lvl == (TOTAL_LEVELS - 1))
                currUnit = custom[BLUE][i];
            else if (lvl == TOTAL_LEVELS)
                currUnit = customRandom[BLUE][i];
            
            var drawX, drawY;
            
            if (i < 4)
            {
                drawX = 224 + (32 * i);
                drawY = 80;
            }
            else
            {
                drawX = 224 + (32 * (i - 4));
                drawY = 112;
            }
            
            if ((flickerCustom[1] || i != selIndex[BLUE]) || selY[RED] == 0)
                draw_sprite(scr02_GetSprite(currUnit, 0), 0, drawX, drawY);
        }
        
        for (var i = 0; i < levels[lvl][RED_HP]; i++)
        {
            if (flickerCustom[0] || selY[RED] != 3)
                draw_sprite(s02_Flag, 0, 136 - (24 * i), 168);
        }
        
        for (var i = 0; i < levels[lvl][BLUE_HP]; i++)
        {
            if (flickerCustom[1] || selY[BLUE] != 3)
                draw_sprite_ext(s02_Flag, 0, 248 + (24 * i), 168, -1, 1, 0, c_white, 1);
        }
    }
    
    draw_set_color(global.palette[8]);
    draw_text_ce(192, 192, levels[lvl][TIP], 1);
}

if (state == STATE_LEVEL_GEN)
    scrFillScreen(0);

if (state == STATE_PLAY || state == STATE_MATCH_OVER)
{
    draw_sprite(s02_HUD, 0, 0, 0);
    var compressedTimer = floor(timer / 22) + 1;
    
    if (substate != SUB_CONTROL)
        compressedTimer = 0;
    
    if (compressedTimer > 9)
        compressedTimer = 9;
    
    if (!PUZZLE_MODE)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        
        if (substate == SUB_CONTROL)
            draw_text(188, 4, string(compressedTimer));
    }
    else
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        
        if (movesLeft <= 0)
            draw_text(188, 4, "-");
        else
            draw_text(188, 4, string(movesLeft));
    }
    
    if (substate == SUB_CONTROL)
    {
        var numTimerBlocks = ceil(timer / 6.5);
        
        if (numTimerBlocks < compressedTimer)
            numTimerBlocks = compressedTimer;
        
        for (var i = 0; i < numTimerBlocks; i++)
        {
            draw_sprite(s02_HUD, 2, 199 + (4 * i), 5);
            draw_sprite(s02_HUD, 2, 179 - (4 * i), 5);
        }
        
        with (o02_Hourglass)
            visible = false;
    }
    else
    {
        with (o02_Hourglass)
            visible = true;
    }
    
    if (substate == SUB_READY && state == STATE_PLAY)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        draw_text_bg_centered(192, 104, scrStringEven("get_ready", 3), 0, 8, 8, false);
    }
    
    if (fastForward && !PUZZLE_MODE && state == STATE_PLAY)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(192, 32, "fast_forward", 0, 0, 4);
    }
    
    if (players == 2)
    {
        heroAnnouncementCounter = 0;
        
        if (turnCounter == TURNS_TIL_SPEED_UP || turnCounter == (TURNS_TIL_SPEED_UP + 1))
        {
            if (flicker10)
            {
                scrSetFont(global.fontFancyShort);
                draw_set_color(c_white);
                draw_text_bg_centered(192, 104, scrStringEven("double_time", 3), 0, 8, 8, false);
            }
        }
    }
    
    if (players == 2)
    {
        heroAnnouncementCounter = 0;
        
        if (turnCounter == TURNS_TIL_SECOND_SPEED_UP || turnCounter == (TURNS_TIL_SECOND_SPEED_UP + 3))
        {
            if (flicker10)
            {
                scrSetFont(global.fontFancyShort);
                draw_set_color(c_white);
                draw_text_bg_centered(192, 104, scrStringEven("triple_time", 3), 0, 8, 8, false);
            }
        }
    }
    
    if (heroAnnouncementTimer)
    {
        heroAnnouncementTimer--;
        
        if (flicker10)
        {
            scrSetFont(global.fontFancyShort);
            draw_set_color(c_white);
            draw_text_bg_centered(192, 104, scrStringEven("hero_appears", 3), 0, 8, 8, false);
        }
    }
    
    if (mode == MODE_ENDLESS)
    {
        scrSetFont(global.fontGrimstone);
        draw_set_color(c_white);
        draw_sprite(s02_HUD, 5, 328, 0);
        draw_text(332, 4, "000000");
        var _displayPoints = floor(points - pointsDelta);
        var _pointStr;
        
        if (_displayPoints < 1000000)
            _pointStr = string_format(_displayPoints, 6, 0);
        else
            _pointStr = string_format(_displayPoints / 1000000, 1, 3) + "M";
        
        draw_text(332, 4, _pointStr);
        
        if (multBlink)
            multBlink--;
        
        if (pointsDelta)
            pointsDelta -= (pointMultiplier / 30);
        
        if (pointsDelta < 0)
            pointsDelta = 0;
        
        if ((floor(multBlink / 12) % 2) == 0)
        {
            draw_set_color(global.palette[16]);
            draw_text(348, 20, "+000");
            draw_text(356, 20, string_format(pointMultiplier, 3, 0));
        }
    }
    
    if (hasHero)
    {
        draw_sprite(s02_HUD, 1, 0, 0);
        
        if (heroCounter[RED] >= 5)
        {
            if (flicker10)
                draw_sprite(s02_HUD, 4, 12, 4);
        }
        else
        {
            for (var i = 1; i <= min(heroCounter[RED], 4); i++)
                draw_sprite(s02_HUD, 3, 4 + (8 * i), 4);
        }
        
        if (players == 2)
        {
            draw_sprite(s02_HUD, 1, 328, 0);
            
            if (heroCounter[BLUE] >= 5)
            {
                if (flicker10)
                    draw_sprite(s02_HUD, 4, 340, 4);
            }
            else
            {
                for (var i = 1; i <= min(heroCounter[BLUE], 4); i++)
                    draw_sprite(s02_HUD, 3, 332 + (8 * i), 4);
            }
        }
    }
    
    if (state == STATE_PLAY && substate > 0)
    {
        draw_sprite(selSprite[1], selImage[1], selDrawX[1], selDrawY[1]);
        
        if (selRight[1])
            draw_sprite(selSprite[1], 1, selDrawX[1], selDrawY[1]);
        
        if (selUp[1])
            draw_sprite(selSprite[1], 2, selDrawX[1], selDrawY[1]);
        
        if (selLeft[1])
            draw_sprite(selSprite[1], 3, selDrawX[1], selDrawY[1]);
        
        if (selDown[1])
            draw_sprite(selSprite[1], 4, selDrawX[1], selDrawY[1]);
        
        if (players == 2)
        {
            draw_sprite_ext(selSprite[2], selImage[2], selDrawX[2] + 32, selDrawY[2], -1, 1, 0, c_white, 1);
            
            if (selRight[2])
                draw_sprite(selSprite[2], 1, selDrawX[2], selDrawY[2]);
            
            if (selUp[2])
                draw_sprite(selSprite[2], 2, selDrawX[2], selDrawY[2]);
            
            if (selLeft[2])
                draw_sprite(selSprite[2], 3, selDrawX[2], selDrawY[2]);
            
            if (selDown[2])
                draw_sprite(selSprite[2], 4, selDrawX[2], selDrawY[2]);
        }
    }
}

if (state == STATE_MATCH_OVER && substate >= 2)
{
    draw_sprite(s02_Window, 0, 112, 76);
    scrSetFont(global.fontFancyShort);
    
    if (mode == MODE_ENDLESS)
    {
        draw_set_color(#E03C32);
        
        if (!newHighScore)
        {
            draw_text_ce(192, 96, scrStringVal("score", string(points)), 4);
        }
        else
        {
            draw_text_ce(192, 88, scrString("new_high_score"), 4);
            draw_text_ce(192, 104, string(points), 4);
        }
    }
    else if (winner == RED)
    {
        draw_set_color(#E03C32);
        scrStringDrawCenterAltExt(192, 96, "red_wins", 0, 0, 4);
    }
    else if (winner == BLUE)
    {
        draw_set_color(#006AB4);
        scrStringDrawCenterAltExt(192, 96, "blue_wins", 0, 0, 4);
    }
    else if (winner == DRAW)
    {
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(192, 96, "draw", 0, 0, 4);
    }
    
    if (stateCounter > 120 && flicker10)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        draw_text_ce(192, 120, scrString("press_button"), 4);
    }
}

if (state == STATE_CREDITS)
{
    if (flicker10 && substate == SUB_VICTORY)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        draw_text_bg_centered(192, 104, scrStringEven("won_campaign", 3), 0, 8, 8, false);
    }
    
    if (substate == SUB_END)
    {
        scrSetFont(global.fontFancyShort);
        draw_set_color(c_white);
        draw_text_bg_centered(192, 104, scrStringEven("the_end", 3), 0, 8, 8, false);
    }
}

if (state == STATE_RANKED)
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, 384, 216, 0);
    draw_set_color(c_white);
    scrSetFont(global.fontFancyShort);
    scrStringDraw(176, 72, "rank");
    var hundredsDigit = floor(rank / 100);
    var tensDigit = floor((rank - (hundredsDigit * 100)) / 10);
    var onesDigit = rank - (hundredsDigit * 100) - (tensDigit * 10);
    
    if (rank < 100)
    {
        draw_sprite(s02_RankNumbers, string((2 * tensDigit) + 1), 176, 88);
        draw_sprite(s02_RankNumbers, string((2 * onesDigit) + 1), 192, 88);
    }
    else if (rank >= 100)
    {
        draw_sprite_ext(s02_RankNumbers, string((2 * hundredsDigit) + 1), 168, 88, 1, 1, 0, global.palette[2], 1);
        draw_sprite_ext(s02_RankNumbers, string((2 * tensDigit) + 1), 184, 88, 1, 1, 0, global.palette[2], 1);
        draw_sprite_ext(s02_RankNumbers, string((2 * onesDigit) + 1), 200, 88, 1, 1, 0, global.palette[2], 1);
    }
    
    var rankName = "private";
    
    if (rank >= 20)
        rankName = "first_class";
    
    if (rank >= 30)
        rankName = "corporal";
    
    if (rank >= 40)
        rankName = "sergeant";
    
    if (rank >= 50)
        rankName = "lieutenant";
    
    if (rank >= 60)
        rankName = "captain";
    
    if (rank >= 70)
        rankName = "major";
    
    if (rank >= 80)
        rankName = "colonel";
    
    if (rank >= 90)
        rankName = "general";
    
    if (rank >= 100)
        rankName = "lord";
    
    if (rank >= 110)
        rankName = "baron";
    
    if (rank >= 120)
        rankName = "viscount";
    
    if (rank >= 130)
        rankName = "earl";
    
    if (rank >= 140)
        rankName = "marquess";
    
    if (rank >= 150)
        rankName = "duke";
    
    if (rank >= 160)
        rankName = "prince";
    
    if (rank >= 170)
        rankName = "monarch";
    
    if (rank >= 180)
        rankName = "emperor";
    
    if (rank >= 190)
        rankName = "demigod";
    
    if (rank >= 200)
        rankName = "god";
    
    scrSetFont(global.fontFancyShort);
    
    if (rank >= 10)
        scrStringDrawCenterAltExt(192, 112, rankName, 0, 0, 3);
    
    if (substate == SUB_INPUT)
    {
        if (statePrev != STATE_MENU)
        {
            scrSetFont(global.fontFancyShort);
            
            if (menuY == 0)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterAltExt(192, 160, "play_again", 0, 0, 4);
            
            if (menuY == 1)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterAltExt(192, 176, "quit", 0, 0, 4);
        }
        else if (flicker10)
        {
            scrSetFont(global.fontFancyShort);
            draw_set_color(c_white);
            scrStringDrawCenterAltExt(192, 160, "press_button", 0, 0, 4);
        }
    }
    
    scrSetFont(global.fontFancyShort);
    draw_set_color(global.palette[8]);
    
    if (highestRank > 10)
        draw_text(0, 0, scrStringVal("best", highestRank));
}

if (state == STATE_PUZZLE_SETUP)
{
    scrFillScreen(0);
    draw_set_color(c_white);
    scrSetFont(global.fontFancyShort);
    scrStringDrawCE(192, 56, "puzzle_mode", 4);
    
    if (puzzleY == 0)
        draw_set_color(global.palette[2]);
    else
        draw_set_color(c_white);
    
    if (MOVES_PER_TURN == 0)
        moveString = scrString("unlimited");
    else
        moveString = string(MOVES_PER_TURN);
    
    var moveString = scrStringVal("moves_per_turn", moveString);
    draw_text_ce(192, 80, moveString, 4);
    
    if (puzzleY == 1)
        draw_set_color(global.palette[2]);
    else
        draw_set_color(c_white);
    
    if (rank == -10)
        challengeString = scrString("challenge_survival");
    else
        challengeString = scrStringVal("challenge_rank", rank);
    
    var challengeString = scrStringVal("challenge", challengeString);
    draw_text_ce(192, 96, challengeString, 4);
}
