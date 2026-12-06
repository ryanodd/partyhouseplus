scrFontDefault();

if (state == STATE_LEVEL_GEN)
    scrFillScreen(0);

if (state == STATE_LEVEL_INTRO)
{
    scrFillScreen(0);
    draw_set_color(c_white);
    scrSetFont(global.fontBlockyTall);
    var levelString;
    
    if (level <= 25)
    {
        levelString = scrStringVal("level", level);
        levelString = string_even(levelString, 4);
    }
    else
    {
        levelString = scrStringExt("final_showdown", "*", 42, 4);
    }
    
    draw_text_centered(192, 64, levelString, 16);
    scrFontDefault();
    draw_text_ce(192, 88, scrStringVal("goal_percent", paintGoal), 4);
    var leftX = floor((384 - (numLives * 32)) / 2) + 12;
    
    for (var i = 0; i < numLives; i++)
    {
        if (i == (numLives - 1) && subState == 1)
        {
            if ((floor(stateTimer / 8) % 2) == 0)
                draw_sprite(s49_Racer1, 0, leftX + (32 * i), 124);
        }
        else
        {
            draw_sprite(s49_Racer1, 0, leftX + (32 * i), 124);
        }
    }
    
    draw_set_color(global.palette[13]);
    
    if (totalScore > 0)
        draw_text_ce(192, 144, scrStringVal("score", totalScore), 4);
}

if (state == STATE_GET_READY)
{
    if (stateTimer >= 0)
    {
        if ((floor(stateTimer / 8) % 2) == 0)
            draw_set_color(global.palette[2]);
        else
            draw_set_color(c_white);
        
        var readyString = scrString("get_ready") + " ";
        readyString += string(ceil((90 - stateTimer) / 30));
        readyString = string_even(readyString, 4);
        draw_text_bg_centered(192, 96, readyString, 0, 8, 8, true);
    }
}

if (state == STATE_GET_READY || state == STATE_PLAY || state == STATE_MATCH_OVER || state == STATE_CHEAT_MATCH_OVER)
{
    draw_set_color(c_black);
    draw_rectangle(360, 0, 383, 215, false);
    var left = 360;
    var top = 8;
    var right = 383;
    var bot = 191;
    draw_set_color(global.palette[10]);
    var barPos = bot - (((bot - top) * matchTimer) / matchLength);
    barPos = floor(barPos / 8) * 8;
    
    if (matchTimer > 0)
        draw_rectangle(left, barPos, right, bot, false);
    
    draw_sprite(s49_Hud, 0, 360, 0);
    
    if (global.cheatID == 3)
        draw_sprite(s49_Hud, 1, 360, 0);
    
    if (matchTimer <= (WARNING_TIME + 24) && roundedTime >= 0 && !clockStopped && state != STATE_MATCH_OVER && state != STATE_CHEAT_MATCH_OVER)
    {
        if (flicker8)
            draw_set_color(global.palette[3]);
        else
            draw_set_color(c_white);
        
        var warningString = scrString("warning");
        
        if (stateTimer == 2)
            warningString += (" " + string(roundedTime));
        else
            warningString += " !";
        
        warningString = string_even(warningString, 4);
        draw_text_bg_centered(warningX, 96, warningString, 0, 8, 8, true);
    }
    else if (numPlayers == 1)
    {
        with (o49_PowerUps)
        {
            if (triggerTimer && player == 1)
            {
                if ((floor(triggerTimer / 8) % 2) == 1)
                {
                    var puString = scrStringExt("pu_" + string(image_index), "*", 36, 4);
                    
                    if (multi)
                        puString = scrStringExt("pu_multi_" + string(image_index), "*", 36, 4);
                    
                    draw_set_color(c_white);
                    draw_text_bg_centered(192, 96, puString, 0, 8, 8, true);
                }
            }
        }
    }
}

if (state == STATE_MATCH_OVER && subState == 1)
{
    scrFontDefault();
    
    if (numPlayers == 2 && (redPercent >= INSTANT_WIN_THRESHOLD_2P || bluePercent >= INSTANT_WIN_THRESHOLD_2P))
        draw_text_bg_centered(192, 96, scrStringEven("blowout", 4), 0, 8, 8, true);
    else if (numPlayers == 1 && (redPercent >= INSTANT_LOSS_THRESHOLD_1P || bluePercent >= INSTANT_WIN_THRESHOLD_1P))
        draw_text_bg_centered(192, 96, scrStringEven("match_over", 4), 0, 8, 8, true);
    else
        draw_text_bg_centered(192, 96, scrStringEven("time_up", 4), 0, 8, 8, true);
    
    with (o49_PowerUps)
        triggerTimer = 0;
}

if (state == STATE_MATCH_OVER && subState >= 2)
{
    if (numPlayers == 1)
    {
        draw_set_color(c_black);
        draw_rectangle(64, 64, 319, 151, false);
        draw_set_color(c_white);
        draw_rectangle(64, 64, 319, 151, true);
        
        if (redPercent < INSTANT_LOSS_THRESHOLD_1P && bluePercent < INSTANT_WIN_THRESHOLD_1P)
        {
            var tempBlue = floor(stateTimer);
            var barLeft = 104;
            var barRight = 303;
            var barTop = 88;
            var barBot = 111;
            var goalX = barLeft + floor(((barRight - barLeft) * paintGoal) / 100);
            
            if (tempBlue > bluePercent)
                tempBlue = bluePercent;
            
            draw_set_color(global.palette[21]);
            draw_text(72, 96, string(tempBlue) + "%");
            
            if (bluePercent > 0)
            {
                var paintX = barLeft + floor(((barRight - barLeft) * tempBlue) / 100);
                draw_set_color(global.palette[21]);
                draw_rectangle(barLeft, barTop, min(paintX, goalX), barBot, false);
                
                if (tempBlue > paintGoal)
                {
                    draw_set_color(global.palette[13]);
                    draw_rectangle(goalX + 1, barTop, paintX, barBot, false);
                }
                
                draw_set_color(c_white);
                draw_rectangle(barLeft, barTop, barRight, barBot, true);
            }
            
            draw_set_color(c_white);
            draw_line(goalX + 1, barTop - 1, goalX + 1, barBot + 4);
            scrStringDrawExt(goalX - 16, 120, "goal", "*", 4, 4);
            
            if (tempBlue > paintGoal)
            {
                draw_set_color(global.palette[13]);
                var scoreString = scrStringVal("score_plus", tempBlue - paintGoal);
                draw_text_ce(192, 136, scoreString, 4);
            }
        }
        else if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
        {
            var barLeft = 104;
            var barRight = 303;
            var barTop = 88;
            var barBot = 111;
            var tempBlue = floor(stateTimer);
            
            if (tempBlue > bluePercent)
                tempBlue = bluePercent;
            
            draw_set_color(global.palette[13]);
            draw_text(72, 96, string(bluePercent) + "%");
            
            if (bluePercent > 0)
            {
                var paintX = barLeft + floor(((barRight - barLeft) * tempBlue) / 100);
                draw_set_color(global.palette[13]);
                draw_rectangle(barLeft, barTop, paintX, barBot, false);
                draw_set_color(c_white);
                draw_rectangle(barLeft, barTop, barRight, barBot, true);
            }
            
            draw_set_color(c_white);
            var winX = barLeft + floor(((barRight - barLeft) * INSTANT_WIN_THRESHOLD_1P) / 100);
            draw_line(winX + 1, barTop - 1, winX + 1, barBot + 4);
            draw_set_halign(fa_right);
            scrStringDraw(304, 120, "perfect");
            draw_set_halign(fa_left);
        }
        else
        {
            var barLeft = 104;
            var barRight = 303;
            var barTop = 88;
            var barBot = 111;
            var tempRed = floor(stateTimer);
            
            if (tempRed > redPercent)
                tempRed = redPercent;
            
            draw_set_color(global.palette[15]);
            draw_text(72, 96, string(redPercent) + "%");
            
            if (redPercent > 0)
            {
                var paintX = barLeft + floor(((barRight - barLeft) * tempRed) / 100);
                draw_set_color(global.palette[15]);
                draw_rectangle(barLeft, barTop, paintX, barBot, false);
                draw_set_color(c_white);
                draw_rectangle(barLeft, barTop, barRight, barBot, true);
            }
            
            draw_set_color(c_white);
            var loseX = barLeft + floor(((barRight - barLeft) * INSTANT_LOSS_THRESHOLD_1P) / 100);
            draw_line(loseX + 1, barTop - 1, loseX + 1, barBot + 4);
            scrStringDrawCE(loseX, 120, "lose", 4);
        }
        
        if (subState >= 3)
        {
            draw_set_color(c_white);
            
            if (flicker8)
                draw_text_centered(192, 72, matchString, 8);
        }
    }
    
    if (numPlayers == 2)
    {
        draw_set_color(c_black);
        draw_rectangle(64, 64, 319, 151, false);
        draw_set_color(c_white);
        draw_rectangle(64, 64, 319, 151, true);
        var tempBlue = floor(stateTimer);
        
        if (tempBlue > bluePercent)
            tempBlue = bluePercent;
        
        draw_set_color(global.palette[21]);
        draw_text(72, 96, string(tempBlue) + "%");
        
        if (bluePercent > 0)
            scrDrawVarBar(104, 88, 303, 111, 0, tempBlue, 100, global.palette[21], 0);
        
        var tempRed = floor(stateTimer);
        
        if (tempRed > redPercent)
            tempRed = redPercent;
        
        draw_set_color(global.palette[15]);
        draw_text(72, 128, string(tempRed) + "%");
        
        if (redPercent > 0)
            scrDrawVarBar(104, 120, 303, 143, 0, tempRed, 100, global.palette[15], 0);
        
        if (subState >= 3)
        {
            draw_set_color(c_white);
            
            if (flicker8)
                draw_text_centered(192, 72, matchString, 8);
        }
    }
}

if (state == STATE_GAME_OVER)
{
    scrFillScreen(0);
    scrSetFont(global.fontBlockyTall);
    draw_set_color(c_white);
    draw_text_centered(192, 32, scrStringExt("game_over", "*", 24, 4), 16);
    scrSetFont(global.fontDefault);
    draw_set_color(global.palette[13]);
    draw_text_ce(192, 64, scrStringVal("score", totalScore), 4);
    
    if (totalScore == highestScore && flicker8)
    {
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(192, 80, "new_best", totalScore, 24, 4);
    }
    
    scrSetFont(global.fontDefault);
    
    for (var i = 1; i <= LAST_LEVEL; i++)
    {
        if (i <= 5)
        {
            draw_set_color(c_white);
            draw_text(40, 96 + (i * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(64, 96 + (i * 16), string(levelScore[i]));
        }
        else if (i <= 10)
        {
            draw_set_color(c_white);
            draw_text(104, 96 + ((i - 5) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(128, 96 + ((i - 5) * 16), string(levelScore[i]));
        }
        else if (i <= 15)
        {
            draw_set_color(c_white);
            draw_text(168, 96 + ((i - 10) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(192, 96 + ((i - 10) * 16), string(levelScore[i]));
        }
        else if (i <= 20)
        {
            draw_set_color(c_white);
            draw_text(232, 96 + ((i - 15) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(256, 96 + ((i - 15) * 16), string(levelScore[i]));
        }
        else if (i <= 25)
        {
            draw_set_color(c_white);
            draw_text(296, 96 + ((i - 20) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(320, 96 + ((i - 20) * 16), string(levelScore[i]));
        }
    }
}

if (state == STATE_GAME_COMPLETE)
{
    scrFillScreen(0);
    scrSetFont(global.fontBlockyTall);
    var str = scrStringExt("game_complete", "*", 24, 4);
    draw_text_centered(192, 32, str, 16);
    draw_set_color(global.palette[13]);
    draw_text_centered(192, 64, string_even(string(totalScore), 4), 16);
    scrSetFont(global.fontDefault);
    
    for (var i = 1; i <= LAST_LEVEL; i++)
    {
        if (i <= 5)
        {
            draw_set_color(c_white);
            draw_text(40, 96 + (i * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(64, 96 + (i * 16), string(levelScore[i]));
        }
        else if (i <= 10)
        {
            draw_set_color(c_white);
            draw_text(104, 96 + ((i - 5) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(128, 96 + ((i - 5) * 16), string(levelScore[i]));
        }
        else if (i <= 15)
        {
            draw_set_color(c_white);
            draw_text(168, 96 + ((i - 10) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(192, 96 + ((i - 10) * 16), string(levelScore[i]));
        }
        else if (i <= 20)
        {
            draw_set_color(c_white);
            draw_text(232, 96 + ((i - 15) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(256, 96 + ((i - 15) * 16), string(levelScore[i]));
        }
        else if (i <= 25)
        {
            draw_set_color(c_white);
            draw_text(296, 96 + ((i - 20) * 16), string_format(i, 2, 0) + ": ");
            draw_set_color(global.palette[13]);
            draw_text(320, 96 + ((i - 20) * 16), string(levelScore[i]));
        }
    }
    
    draw_set_color(global.palette[13]);
    draw_text_ce(192, 192, scrString("final_showdown") + ": " + string(levelScore[26]), 4);
    draw_set_color(c_white);
    var _coverUpText = scrString("final_showdown") + ": ";
    
    repeat (string_length(string(levelScore[26])))
        _coverUpText += " ";
    
    draw_text_ce(192, 192, _coverUpText, 4);
}

if (state == STATE_2P_STATS)
{
    scrFillScreen(0);
    draw_sprite_ext(s49_Racer1, 0, 172, 68, 1, 1, 270, c_white, 1);
    draw_sprite_ext(s49_Racer2, 0, 172, 100, 1, 1, 270, c_white, 1);
    draw_text(208, 64, string(blueWins));
    draw_text(208, 96, string(redWins));
    scrStringDraw(176, 136, "rematch");
    scrStringDraw(176, 152, "quit");
    
    if (blueWins >= redWins)
        draw_sprite_ext(s49_Helicopter1, 0, 164, 140 + (selectY * 16), 1, 1, 270, c_white, 1);
    else
        draw_sprite_ext(s49_Helicopter2, 0, 164, 140 + (selectY * 16), 1, 1, 270, c_white, 1);
}

if (state == STATE_CUTSCENES_INTRO)
{
    scrFillScreen(0);
    var str = "\"" + scrString("cut_name_" + string(scene + 1)) + "\"";
    draw_text_ce(192, 96, str, 4);
}

if (state == STATE_CUTSCENES)
{
    var leftX = 384 * (subScene + 1);
    var topY = 216 * scene;
    
    if (scene == 0 && subScene == 1)
    {
        var str = scrStringExt("cutscene_1", "*", 42, 4);
        draw_text_centered(leftX + 192, topY + 24, str, 8);
    }
    
    if (scene == 0 && subScene == 2)
    {
        var str = scrStringExt("cutscene_2", "*", 10, 4);
        draw_text_centered(leftX + 336, topY + 16, str, 8);
        str = scrStringExt("cutscene_3", "*", 10, 4);
        draw_text_centered(leftX + 336, topY + 32, str, 8);
    }
    
    if (scene == 1 && subScene == 0)
    {
        var str = scrStringExt("cutscene_4", "*", 42, 4);
        draw_text_centered(leftX + 192, topY + 24, str, 8);
    }
    
    if (scene == 5 && subScene == 1)
    {
        draw_set_color(c_black);
        scrSetFont(global.fontDefaultNoShadow);
        
        for (var i = 1; i <= 6; i++)
        {
            var _str = scrStringManual("game_credits_49_" + string(i), 0);
            _str = string_even(_str, 3);
            draw_text_centered(leftX + 192, topY + (24 * i), _str, 8);
        }
        
        scrSetFont(global.fontBlockyTall);
        var str = scrStringExt("the_end", "*", 42, 4);
        draw_text_centered(leftX + 192, topY + 184, str, 16);
    }
}

if (state == STATE_LEVEL_SELECT)
{
    scrFillScreen(0);
    scrSetFont(global.fontTall);
    draw_set_color(c_white);
    draw_text_ce(192, 88, "< " + scrStringVal("level", levelSel) + " >", 4);
}

if (state == STATE_CHEAT_MATCH_OVER)
{
    draw_set_color(c_white);
    
    if (verify(o49_Racer) && o49_Racer.crashTimer > 0)
        scrStringDrawCE(176, 96, "game_over", 4);
    else if (matchTimer <= 0)
        scrStringDrawCE(176, 96, "game_over", 4);
    else if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
        scrStringDrawCE(176, 96, "you_win", 4);
}
