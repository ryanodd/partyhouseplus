draw_set_color(c_white);
scrSetFont(global.fontDefault);
strSecs = string(secs);
strMins = string(mins);
strHours = string(hours);

if (secs < 10)
    strSecs = "0" + string(secs);

if (mins < 10)
    strMins = "0" + string(mins);

if (secs < 10)
    strSecs = "0" + string(secs);

scrDrawTextCenteredPoint(strHours + ":" + strMins + ":" + strSecs, 56, 13, 8);

if (turn < 10)
    draw_text(328, 4, string(turn) + "/" + string(ROUND_NUM));
else
    scrStringDraw(328, 4, "last");

scrStringDraw(8, 35, "pieces");
scrDrawTextCenteredPoint(string(pieces), 84, 35, 8);

if (!detAvail)
{
    draw_sprite(s05_DetonateButtonOff, 0, 8, 176);
    draw_set_color(global.palette[16]);
}

scrSetFont(global.fontTall);
scrStringDraw(16, 188, "detonate");
draw_set_color(c_white);

if (state == STATE_PLACE_PIECE && cancelTimer >= 16)
{
    scrFontDefault();
    scrStringDrawCE(56, 120, "cancel", 4);
    draw_sprite(s05_CancelTimer, ceil((cancelTimer - 16) / 10), 32, 128);
}
else if (state == STATE_PLACE_PIECE)
{
    scrFontDefault();
    scrDrawTextInput(56, 104, scrStringVal("hold_x_to_cancel_1", "[1"), 0, 0, true);
    scrDrawTextInput(56, 112, scrStringVal("hold_x_to_cancel_2", "[1"), 0, 0, true);
    scrDrawTextInput(56, 128, scrStringVal("hold_x_to_cancel_3", "[1"), 0, 0, true);
    scrDrawTextInput(56, 136, scrStringVal("hold_x_to_cancel_4", "[1"), 0, 0, true);
}
else if (metaTrigger)
{
    scrFontDefault();
    var _msg = scrStringManual("game_meta_message_5", 0);
    _msg = string_line_breaks(_msg, 8, 8);
    
    for (var i = 0; i < array_length(_msg); i++)
        draw_text_ce(56, 96 + (8 * i), _msg[i], 4);
}

if (pieces > 0)
{
    for (var i = 0; i < 3; i += 1)
    {
        var pieceSprite = scr05_GetPieceSprite(sel[i]);
        
        if (pieceSprite != -1)
            draw_sprite(pieceSprite, 0, 12 + (32 * i), 56);
    }
}

if (state == STATE_SELECT_PIECE)
{
    if (!detSel && pieces > 0)
        draw_sprite(s05_GreenHand, image_index, 12 + (32 * currSel), 56);
    else
        draw_sprite(s05_GreenHand, image_index, 76, 184);
}

if (state == STATE_ROUND_OVER || state == STATE_GAME_OVER)
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, 111, 216, false);
    
    if (subState >= 1)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        scrStringDrawCenterAltExt(56, 8, "round_over", 0, 12, 4);
    }
    
    if (subState >= 2 && turn != ROUND_NUM)
    {
        draw_sprite(s05_TownieWoman, 0, 16, 40);
        draw_sprite(s05_DemonMinor, 0, 72, 40);
        scrSetFont(global.fontTall);
        draw_text(24, 72, string(townieCounter));
        
        if (demonCounter < 10)
            draw_text(80, 72, string(demonCounter));
        else
            draw_text(76, 72, string(demonCounter));
        
        if (townieCounter == demonCounter)
        {
            draw_text(52, 69, "-");
            draw_text(52, 75, "-");
        }
        
        if (townieCounter > demonCounter)
            draw_text(52, 72, ">");
        
        if (townieCounter < demonCounter)
            draw_text(52, 72, "<");
    }
    
    if (subState >= 4)
    {
        if (demonCounter > townieCounter)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(global.palette[9]);
            scrStringDrawCenterAltExt(56, 104, "lost_round_1", 0, 12, 4);
            scrStringDrawCenterAltExt(56, 120, "lost_round_2", 0, 12, 4);
            scrStringDrawCenterAltExt(56, 136, "lost_round_3", 0, 12, 4);
        }
        else
        {
            scrSetFont(global.fontDefault);
            draw_set_color(global.palette[3]);
            scrStringDrawCenterAltExt(56, 104, "won_round_1", 0, 12, 4);
            scrStringDrawCenterAltExt(56, 120, "won_round_2", 0, 12, 4);
            scrStringDrawCenterAltExt(56, 136, "won_round_3", 0, 12, 4);
        }
    }
    
    if (subState >= 5)
    {
        if (demonCounter == 0)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(global.palette[4]);
            scrStringDrawCenterAltExt(56, 160, "demon_clear_1", 0, 12, 1);
            scrStringDrawCenterAltExt(56, 176, "demon_clear_2", 0, 12, 4);
        }
    }
    
    if (subState >= 6)
    {
        if ((floor(stateTimer / 8) % 2) == 0 || stateTimer >= 240)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(c_white);
            scrStringDrawCenterAltExt(56, 200, "get_ready", 0, 12, 4);
            
            if (stateTimer >= 240)
                draw_sprite(s05_ArrowMore, 0, 104, 208);
        }
    }
}

if (state == STATE_GAME_OVER)
{
    if ((floor(stateTimer / 8) % 2) == 0 || stateTimer >= 240)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(56, 200, "you_lose", 0, 12, 4);
        
        if (stateTimer >= 240)
            draw_sprite(s05_ArrowMore, 0, 104, 208);
    }
}

if (state == STATE_INTRO)
{
    draw_clear_alpha(c_black, 1);
    
    if (subState <= 1)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        var xLeft = (384 - INTRO_LINE_WIDTH) / 2;
        draw_sprite(s05_TextBox, 0, xLeft - 24, 88);
        draw_text_ext(xLeft, 104, scrMessageWrite(4), 16, INTRO_LINE_WIDTH);
        
        if (textMessagePos >= textMessageLength)
            draw_sprite(s05_ArrowMore, 0, xLeft + 128, 144);
    }
    
    if (subState == 2)
    {
        if ((floor(stateTimer / 8) % 2) == 0)
        {
            if ((stateTimer / 8) == floor(stateTimer / 8))
            {
                var newX;
                
                do
                    newX = scrIRandomRange(0, 5) * 64;
                until (abs(lightningX - newX) > 128);
                
                lightningX = newX;
            }
            
            draw_sprite(s05_Lightning, 0, lightningX, 0);
        }
    }
    
    draw_sprite(womanSprite, 0, round(womanX), round(womanY));
    draw_sprite(manSprite, 0, round(manX), round(manY));
}

if (state == STATE_VICTORY && subState >= 2)
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, 111, 216, false);
    draw_set_color(c_white);
    scrSetFont(global.fontTall);
    scrStringDrawCenterAltExt(56, 8, "you_win", 0, 12, 4);
    
    if (subState >= 3)
    {
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        draw_text(40, 32, string(SCORE_WIN_BONUS));
    }
    
    if (subState >= 4)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[4]);
        scrStringDrawCenterAltExt(56, 64, "leftover_bonus_1", 0, 12, 4);
        scrStringDrawCenterAltExt(56, 72, "leftover_bonus_2", 0, 12, 4);
    }
    
    if (subState >= 5)
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[4]);
        draw_text(40, 88, string(leftoverPieces * SCORE_PIECE_BONUS));
    }
    
    if (subState >= 6)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[6]);
        scrStringDrawCenterAltExt(56, 112, "time_bonus", 0, 12, 4);
    }
    
    if (subState >= 7)
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[6]);
        draw_text(40, 128, string(floor(finalMinutes * SCORE_MINUTE_PENALTY)));
    }
    
    if (subState >= 8)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[3]);
        scrStringDrawCenterAltExt(56, 152, "final_score", 0, 12, 4);
    }
    
    if (subState >= 9)
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[3]);
        draw_text(40, 168, string(finalScore));
    }
    
    if (subState >= 10)
    {
        if ((floor(stateTimer / 8) % 2) == 0 || stateTimer >= 240)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(c_white);
            
            if (finalScore >= SCORE_GOAL)
                scrStringDrawCenterAltExt(56, 200, "rating_1", 0, 12, 4);
            else if (finalScore >= (SCORE_GOAL / 2))
                scrStringDrawCenterAltExt(56, 200, "rating_2", 0, 12, 4);
            else
                scrStringDrawCenterAltExt(56, 200, "rating_3", 0, 12, 1);
            
            if (stateTimer >= 240)
                draw_sprite(s05_ArrowMore, 0, 104, 208);
        }
    }
}

if (state == STATE_CREDITS)
{
    scrFillScreen(0);
    
    if (subState > 1 && !instance_exists(o05_EndChar) && !instance_exists(oDCut))
    {
        scrSetFont(global.fontTall);
        scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96, "the_end", 0, 0, 4);
        scrSetFont(global.fontDefault);
    }
}

if (state == STATE_RESTART)
    scrFillScreen(0);
