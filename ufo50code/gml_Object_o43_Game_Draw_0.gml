if (state == STATE_MODE_SELECT)
{
    if (subState != 7)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 216, 0);
        draw_set_color(c_white);
    }
    
    if (subState == 4)
    {
        draw_set_color(global.palette[31]);
        draw_rectangle(0, 0, 384, 216, 0);
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        scrStringDrawExt(152, 96, "draft_team", 0, 16, 0);
        scrStringDrawExt(152, 112, "build_team", 0, 16, 0);
        
        if (scrTransitionDone())
        {
            if (flicker8)
                draw_sprite(s43_Beanbag, 0, 136, 99 + (titleY * 16));
            else
                draw_sprite(s43_BeanbagSliding, 0, 136, 99 + (titleY * 16));
        }
    }
    else if (subState == 7)
    {
        draw_set_color(global.palette[31]);
        draw_set_alpha(0.65);
        draw_rectangle(0, 0, 384, 216, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 24, "option_title", 4);
        scrSetFont(global.fontDefault);
        scrStringDrawExt(88, 80, "option_point_goal", 0, 16, 0);
        scrStringDrawExt(88, 96, "option_max_bags", 0, 16, 0);
        scrStringDrawExt(88, 112, "option_special_cost", 0, 16, 0);
        scrStringDrawExt(88, 128, "option_teammate", 0, 16, 0);
        scrStringDrawExt(88, 144, "option_jump", 0, 16, 0);
        scrStringDrawExt(88, 160, "option_exit", 0, 16, 0);
        draw_text(224, 80, string(POINT_GOAL));
        draw_text(224, 96, string(MAX_BAGS));
        draw_text(224, 112, SPECIAL_COST);
        draw_text(224, 128, scrString("setting_teammate_" + string(TM_AI + 1)));
        draw_text(224, 144, scrString("setting_jump_" + string(TM_JUMP_SYNC + 1)));
        
        if (scrTransitionDone())
        {
            if (flicker8)
                draw_sprite(s43_Beanbag, 0, 72, 83 + (titleY * 16));
            else
                draw_sprite(s43_BeanbagSliding, 0, 72, 83 + (titleY * 16));
        }
    }
}

if (state == STATE_DRAFT)
{
    draw_set_color(global.palette[29]);
    draw_rectangle(0, 0, 384, 79, false);
    draw_set_color(global.palette[29]);
    draw_rectangle(0, 168, 384, 216, false);
    draw_set_color(global.palette[31]);
    draw_set_alpha(0.65);
    draw_rectangle(0, 80, 384, 167, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    
    if (subState == 2)
    {
        if (draftPlayer != 3)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(c_white);
            
            if (metaTrigger >= 1800)
            {
                draw_text_bg_centered(192, 176, scrStringManual("game_meta_message_43_1", 0), 0, 8, 8, 0);
                draw_text_bg_centered(192, 184, scrStringManual("game_meta_message_43_2", 0), 0, 8, 8, 0);
                draw_text_bg_centered(192, 192, scrStringManual("game_meta_message_43_3", 0), 0, 8, 8, 0);
            }
            else
            {
                draw_text_bg_centered(192, 176, scrStringEven("draft_your_athlete", 4), 0, 8, 8, 0);
            }
        }
        
        draw_sprite(s43_DraftPicker, draftTeam - 1, (draftX * 32) + 96, 144);
        draw_sprite(s43_DraftPicker, draftPlayer + 1, (draftX * 32) + 96, 144);
        draw_sprite(s43_InfoBox, 0, 96, 16);
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        draw_text(104, 24, chars[draftOptions[draftX]][NAME]);
        
        if (winners[draftOptions[draftX]])
            draw_sprite(s43_TrophyIcon, 0, 112 + (8 * string_length(chars[draftOptions[draftX]][NAME])), 32);
        
        scrSetFont(global.fontDefault);
        draw_text_ext(104, 48, scrString("special_throw"), 8, 56);
        var sp = chars[draftOptions[draftX]][ST];
        scr43_DrawSpecialThrowIcon(sp, 176, 56);
        draw_text_ext(200, 48, scrString("special_action"), 8, 56);
        var sa = chars[draftOptions[draftX]][SA];
        scr43_DrawSpecialActionIcon(sa, 272, 56);
        
        if (draftTeam == 1)
            draw_set_color(global.palette[9]);
        else if (draftTeam == 2)
            draw_set_color(global.palette[13]);
        
        var tr = chars[draftOptions[draftX]][TRAIT_TEXT];
        draw_text(104, 72, tr);
        draw_line(104, 40, 279, 40);
    }
}

if (state == STATE_FREE_PICK)
{
    draw_set_color(global.palette[29]);
    draw_rectangle(0, 0, 384, 79, false);
    draw_set_color(global.palette[29]);
    draw_rectangle(0, 168, 384, 216, false);
    draw_set_color(global.palette[31]);
    draw_set_alpha(0.65);
    draw_rectangle(0, 80, 384, 167, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    
    for (var p = 0; p < numPlayers; p++)
    {
        var teamFull = false;
        
        if (playMode != COOP && athlete[(2 * p) + 2])
            teamFull = true;
        else if (playMode == COOP && athlete[p + 1])
            teamFull = true;
        
        if (!teamFull)
        {
            var draftPos = draftX[p];
            var xShift;
            
            if (numPlayers == 1)
                xShift = 96;
            else if (numPlayers == 2)
                xShift = 192 * p;
            
            if (playMode != COOP)
            {
                if (flicker8 || p == 0 || draftPos != draftX[0] || athlete[2])
                {
                    draw_sprite(s43_DraftPicker, p, ((draftPos * 24) + 36) - (24 * charUnlock), 144);
                    draw_sprite(s43_DraftPicker, p + 2, ((draftPos * 24) + 36) - (24 * charUnlock), 144);
                }
            }
            else if (playMode == COOP)
            {
                if (flicker8 || p == 0 || draftPos != draftX[0] || athlete[1])
                {
                    draw_sprite(s43_DraftPicker, 0, ((draftPos * 24) + 36) - (24 * charUnlock), 144);
                    draw_sprite(s43_DraftPicker, p + 2, ((draftPos * 24) + 36) - (24 * charUnlock), 144);
                }
            }
            
            draw_sprite(s43_InfoBox, 0, xShift, 16);
            draw_set_color(c_white);
            scrSetFont(global.fontTall);
            draw_text(8 + xShift, 24, chars[draftOptions[draftPos]][NAME]);
            
            if (winners[draftOptions[draftPos]])
                draw_sprite(s43_TrophyIcon, 0, 16 + xShift + (8 * string_length(chars[draftOptions[draftPos]][NAME])), 32);
            
            scrSetFont(global.fontDefault);
            draw_text_ext(8 + xShift, 48, scrStringExt("special_throw", 0, 14, 0), 8, 56);
            var sp = chars[draftOptions[draftPos]][ST];
            scr43_DrawSpecialThrowIcon(sp, 80 + xShift, 56);
            draw_text_ext(104 + xShift, 48, scrStringExt("special_action", 0, 14, 0), 8, 56);
            var sa = chars[draftOptions[draftPos]][SA];
            scr43_DrawSpecialActionIcon(sa, 176 + xShift, 56);
            
            if (p == 0)
                draw_set_color(global.palette[9]);
            else if (p == 1)
                draw_set_color(global.palette[13]);
            
            var tr = chars[draftOptions[draftPos]][TRAIT_TEXT];
            draw_text(8 + xShift, 72, tr);
            draw_line(8 + xShift, 40, 183 + xShift, 40);
        }
    }
}

if (state == STATE_TUTORIAL)
{
    if (subState == 3 || subState == 4)
    {
        draw_sprite(s43_InfoBox, 0, 96, 8);
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        
        if (d != 5 || textMessagePos < 21 || instructionsTimer >= 48)
            currMessage = scrMessageWrite(2);
        
        draw_text_ext(104, 16, currMessage, 16, 176);
        
        if (subState == 4 && textMessagePos >= textMessageLength && flicker8 && d != 4 && d != 5)
            draw_sprite(s43_AdvanceIcon, 0, 272, 64);
        
        if (subState == 4 && textMessagePos >= textMessageLength)
        {
            draw_set_color(global.palette[2]);
            draw_text_ext(104, 160, extraMessage, 8, 176);
        }
        
        if (d == 4 && subState == 4 && textMessagePos >= textMessageLength)
        {
            if (flicker8)
            {
                for (var i = 1; i <= 4; i++)
                {
                    var st = chars[athlete[i]][ST];
                    var xPos = 16 + (32 * i);
                    
                    if (i >= 3)
                        xPos += 192;
                    
                    scr43_DrawSpecialThrowIcon(st, xPos, 140);
                }
            }
        }
        
        if (d == 5 && subState == 4 && textMessagePos >= 20)
        {
            instructionsTimer++;
            
            if (flicker8)
            {
                for (var i = 1; i <= 4; i++)
                {
                    var sa = chars[athlete[i]][SA];
                    var xPos = 16 + (32 * i);
                    
                    if (i >= 3)
                        xPos += 192;
                    
                    scr43_DrawSpecialActionIcon(sa, xPos, 140);
                }
            }
        }
    }
}

if (state == STATE_MATCH_SETUP)
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, 384, 216, 0);
    draw_set_color(c_white);
}

if (state == STATE_PRE_MATCH)
{
    if (playMode == DEMO)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 216, 0);
    }
    else if (numPlayers == 2 && playMode == VS)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 216, 0);
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        
        if (subState == 1)
            scrStringDrawCenterExt("get", 0, 96, 8, 384, 0, 24, 4);
        
        if (subState == 2)
            scrStringDrawCenterExt("ready", 0, 96, 8, 384, 0, 24, 4);
    }
    else if (numPlayers == 1 || playMode == COOP)
    {
        if (subState == 0)
        {
            draw_set_color(c_black);
            draw_rectangle(0, 0, 384, 216, 0);
            draw_set_color(c_white);
            scrSetFont(global.fontTall);
            
            if (game < 6)
                scrStringDrawCenterExt("game_x", 0, 96, 8, 384, game, 24, 4);
            
            if (game == 6)
                scrStringDrawCenterExt("final_game", 0, 96, 8, 384, 0, 24, 4);
        }
        
        if (subState == 4 || subState == 5)
        {
            draw_sprite(s43_InfoBox, 0, 96, 8);
            draw_set_color(c_white);
            scrSetFont(global.fontDefault);
            draw_text_ext(104, 16, scrMessageWrite(2), 16, 176);
            
            if (subState == 4 && textMessagePos >= textMessageLength && flicker8)
                draw_sprite(s43_AdvanceIcon, 0, 272, 64);
        }
    }
}

if (state == STATE_PLAY || state == STATE_MATCH_OVER)
{
    scrSetFont(global.fontDigital2);
    draw_rectangle_color(96, 4, 135, 23, c_black, c_black, c_black, c_black, false);
    draw_rectangle_color(248, 4, 287, 23, c_black, c_black, c_black, c_black, false);
    
    if (tScoreBlink[1])
        tScoreBlink[1]--;
    
    if (tScoreBlink[2])
        tScoreBlink[2]--;
    
    pointScore[1] = min(pointScore[1], POINT_GOAL);
    pointScore[2] = min(pointScore[2], POINT_GOAL);
    
    if (!tScoreBlink[1])
    {
        var scoreRed = string_format(pointScore[1], 3, 0);
        scoreRed = string_replace_all(scoreRed, " ", "0");
        draw_set_color(global.palette[9]);
        
        if (playMode == DEMO && pointScore[1] == POINT_GOAL && pointScore[2] == POINT_GOAL)
            draw_text(104, 8, scrStringManual("game_meta_message_43_7", 0));
        else
            draw_text(104, 8, scoreRed);
    }
    
    if (!tScoreBlink[2])
    {
        var scoreBlue = string_format(pointScore[2], 3, 0);
        scoreBlue = string_replace_all(scoreBlue, " ", "0");
        draw_set_color(global.palette[13]);
        
        if (playMode == DEMO && pointScore[1] == POINT_GOAL && pointScore[2] == POINT_GOAL)
            draw_text(256, 8, scrStringManual("game_meta_message_43_8", 0));
        else
            draw_text(256, 8, scoreBlue);
    }
    
    if (instance_number(o43_Repel) > 0)
    {
        if (o43_Repel.hoverTimer >= 2 && o43_Repel.image_xscale == 1)
        {
            for (var i = 0; i < 16; i += 2)
            {
                for (j = 0; j < 9; j += 2)
                    draw_sprite(s43_RepelFX, 0, (i * 24) + (4 * (timer % 12)), j * 24);
            }
        }
        
        if (o43_Repel.hoverTimer >= 2 && o43_Repel.image_xscale == -1)
        {
            for (var i = 1; i < 17; i += 2)
            {
                for (j = 0; j < 9; j += 2)
                    draw_sprite(s43_RepelFX, 0, (i * 24) - (4 * (timer % 12)), j * 24);
            }
        }
    }
}

if (state == STATE_MATCH_OVER)
{
    if (flicker8)
    {
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        
        if (numPlayers == 2 && playMode == VS)
        {
            if (victor == 1)
                scrStringDrawCenterExt("red_team_wins", 0, 96, 8, 384, 0, 24, 4);
            else if (victor == 2)
                scrStringDrawCenterExt("blue_team_wins", 0, 96, 8, 384, 0, 24, 4);
        }
        else if (victor == 1)
        {
            scrStringDrawCenterExt("you_win", 0, 96, 8, 384, 0, 24, 4);
        }
        else if (victor == 2)
        {
            scrStringDrawCenterExt("you_lose", 0, 96, 8, 384, 0, 24, 4);
        }
        
        var winType;
        
        if (pointScore[1] == 0 || pointScore[2] == 0)
            winType = 3;
        else if (abs(pointScore[1] - pointScore[2]) >= 6)
            winType = 2;
        else if (abs(pointScore[1] - pointScore[2]) <= 2)
            winType = 0;
        else
            winType = 1;
        
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        
        if (winType == 3)
            scrStringDrawCenterExt("perfect", 0, 120, 8, 384, 0, 24, 4);
        
        if (winType == 2)
            scrStringDrawCenterExt("blowout", 0, 120, 8, 384, 0, 24, 4);
        
        if (winType == 0)
            scrStringDrawCenterExt("close_game", 0, 120, 8, 384, 0, 24, 4);
    }
}

if (state == STATE_GAME_OVER)
{
    if (subState >= 2)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 216, 0);
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        
        if (flicker8)
            scrStringDrawCenterExt("eliminated", 0, 24, 8, 384, 0, 42, 4);
    }
}

if (state == STATE_WIN_GAME)
{
    if (subState == 2)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 40, 0);
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        scrStringDrawCenterExt("tournament_winners", 0, 16, 8, 384, 0, 42, 4);
        draw_sprite(s43_Trophy, 0, 160, 64);
        draw_set_color(c_black);
        draw_rectangle(0, 176, 384, 216, 0);
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        scrStringDrawCenterExt("num_blowouts", 0, 192, 8, 384, blowouts, 24, 4);
    }
    else if (subState > 2)
    {
        draw_set_color(c_black);
        draw_rectangle(0, 0, 384, 216, 0);
    }
}
